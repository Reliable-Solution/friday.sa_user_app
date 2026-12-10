import 'dart:developer';
import 'package:geolocator/geolocator.dart';
import 'package:just_the_tooltip/just_the_tooltip.dart';
import 'package:friday_sa/common/widgets/address_widget.dart';
import 'package:friday_sa/features/address/controllers/address_controller.dart';
import 'package:friday_sa/features/cart/controllers/cart_controller.dart';
import 'package:friday_sa/features/coupon/controllers/coupon_controller.dart';
import 'package:friday_sa/features/home/controllers/home_controller.dart';
import 'package:friday_sa/features/item/domain/models/item_model.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/profile/controllers/profile_controller.dart';
import 'package:friday_sa/features/checkout/domain/models/place_order_body_model.dart';
import 'package:friday_sa/features/address/domain/models/address_model.dart';
import 'package:friday_sa/features/cart/domain/models/cart_model.dart';
import 'package:friday_sa/common/models/config_model.dart';
import 'package:friday_sa/features/location/domain/models/zone_response_model.dart';
import 'package:friday_sa/features/checkout/controllers/checkout_controller.dart';
import 'package:friday_sa/features/store/controllers/store_controller.dart';
import 'package:friday_sa/features/store/domain/models/store_model.dart';
import 'package:friday_sa/helper/address_helper.dart';
import 'package:friday_sa/helper/auth_helper.dart';
import 'package:friday_sa/helper/date_converter.dart';
import 'package:friday_sa/helper/price_converter.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/helper/string_extension.dart';
import 'package:friday_sa/util/app_constants.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/custom_app_bar.dart';
import 'package:friday_sa/common/widgets/custom_button.dart';
import 'package:friday_sa/common/widgets/custom_dropdown.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';
import 'package:friday_sa/common/widgets/footer_view.dart';
import 'package:friday_sa/common/widgets/menu_drawer.dart';
import 'package:friday_sa/common/widgets/not_logged_in_screen.dart';
import 'package:friday_sa/features/checkout/widgets/checkout_screen_shimmer_view.dart';
import 'package:friday_sa/features/checkout/widgets/payment_method_bottom_sheet.dart';
import 'package:get/get.dart';
import 'package:friday_sa/features/checkout/widgets/bottom_section.dart';
import 'package:friday_sa/features/checkout/widgets/top_section.dart';
import 'package:flutter/material.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({
    super.key,
    required this.fromCart,
    required this.cartList,
    required this.storeId,
  });
  final List<CartModel?>? cartList;
  final bool fromCart;
  final int? storeId;

  @override
  CheckoutScreenState createState() => CheckoutScreenState();
}

class CheckoutScreenState extends State<CheckoutScreen> {
  final ScrollController _scrollController = ScrollController();
  final JustTheController tooltipController1 = JustTheController();
  final JustTheController tooltipController2 = JustTheController();
  final JustTheController tooltipController3 = JustTheController();

  num? _taxPercent = 0;
  bool? _isCashOnDeliveryActive = false;
  bool? _isDigitalPaymentActive = false;
  bool _isOfflinePaymentActive = false;
  List<CartModel?>? _cartList;
  bool _isWalletActive = false;
  String _deliveryChargeForView = '';
  num? _lastDeliveryCharge;
  String? _lastDeliveryChargeView;
  bool _isSubmittingOrder = false;

  List<AddressModel> address = [];
  bool canCheckSmall = false;
  num? _payableAmount = 0;
  num badWeatherChargeForToolTip = 0;
  num extraChargeForToolTip = 0;
  bool isPassedVariationPrice = false;

  final TextEditingController guestContactPersonNameController =
      TextEditingController();
  final TextEditingController guestContactPersonNumberController =
      TextEditingController();
  final TextEditingController guestEmailController = TextEditingController();
  final TextEditingController guestPasswordController = TextEditingController();
  final TextEditingController guestConfirmPasswordController =
      TextEditingController();
  final FocusNode guestNumberNode = FocusNode();
  final FocusNode guestEmailNode = FocusNode();
  final FocusNode guestPasswordNode = FocusNode();
  final FocusNode guestConfirmPasswordNode = FocusNode();

  @override
  void initState() {
    super.initState();

    initCall();
  }

  Future<void> initCall() async {
    bool isLoggedIn = AuthHelper.isLoggedIn();
    if (!widget.fromCart) {
      Get.find<CheckoutController>().clearPrevData();
    }
    // Get.find<CheckoutController>().setGuestAddress(null, isUpdate: false);
    Get.find<CheckoutController>().initAdditionData();
    final userAddress = AddressHelper.getUserAddressFromSharedPref();
    Get.find<CheckoutController>().streetNumberController.text =
        userAddress?.streetNumber ?? '';
    Get.find<CheckoutController>().houseController.text =
        userAddress?.house ?? '';
    Get.find<CheckoutController>().floorController.text =
        userAddress?.floor ?? '';
    Get.find<CheckoutController>().couponController.text = '';

    if (isLoggedIn) {
      if (Get.find<AddressController>().addressList == null) {
        Get.find<AddressController>().getAddressList();
      }
    }

    // Refresh latest admin config (live payment methods & global toggles)
    // fromCountry: true prevents route() from being called and redirecting to Home
    Get.find<SplashController>().getConfigData(fromCountry: true).then((_) {
      if (mounted) {
        Get.find<CheckoutController>().update();
      }
    });

    // Delay loading secondary non-blocking APIs to allow main store details and distance matrix calculations to load first without network congestion
    Future.delayed(const Duration(milliseconds: 300), () {
      Future.wait([
        Get.find<CheckoutController>().getDmTipMostTapped(),
        Get.find<CheckoutController>().getOfflineMethodList(),
        if (isLoggedIn) ...[
          if (Get.find<ProfileController>().userInfoModel == null)
            Get.find<ProfileController>().getUserInfo(),
          Get.find<CouponController>().getCouponList(),
        ],
      ]);
    });

    Get.find<CheckoutController>().setPreferenceTimeForView(
      '',
      isUpdate: false,
    );

    Get.find<CheckoutController>().setPaymentMethod(-1, isUpdate: false);

    if (Get.find<CheckoutController>().isCreateAccount) {
      Get.find<CheckoutController>().toggleCreateAccount(willUpdate: false);
    }

    if (Get.find<CheckoutController>().isPartialPay) {
      Get.find<CheckoutController>().changePartialPayment(isUpdate: false);
    }

    int? targetStoreId = widget.storeId;
    if (targetStoreId == null) {
      _cartList = [];
      if (GetPlatform.isWeb) {
        await Get.find<CartController>().getCartDataOnline();
      }
      widget.fromCart
          ? _cartList!.addAll(Get.find<CartController>().cartList)
          : _cartList!.addAll(widget.cartList!);
      if (_cartList != null && _cartList!.isNotEmpty) {
        targetStoreId = _cartList![0]!.item!.storeId;
      }
    }

    if (targetStoreId != null) {
      Store? existingStore =
          (Get.find<StoreController>().store?.id == targetStoreId)
          ? Get.find<StoreController>().store
          : (Get.find<StoreController>().cartStore?.id == targetStoreId)
          ? Get.find<StoreController>().cartStore
          : null;

      if (existingStore != null &&
          existingStore.name != null &&
          existingStore.schedules != null) {
        Get.find<CheckoutController>().initCheckoutDataWithStore(
          existingStore,
          fromCart: widget.fromCart,
          notify: false,
        );
      } else {
        Get.find<CheckoutController>().initCheckoutData(
          targetStoreId,
          fromCart: widget.fromCart,
        );
      }
      if (widget.storeId != null) {
        Get.find<CouponController>().removeCouponData(false);
      }
    }
    Get.find<CheckoutController>().pickPrescriptionImage(
      isRemove: true,
      isCamera: false,
    );
    _isWalletActive =
        Get.find<SplashController>().configModel!.customerWalletStatus == 1;
    Get.find<CheckoutController>().updateTips(
      Get.find<CheckoutController>().getSharedPrefDmTipIndex().isNotEmpty
          ? int.parse(Get.find<CheckoutController>().getSharedPrefDmTipIndex())
          : 0,
      notify: false,
    );
    Get.find<CheckoutController>().tipController.text =
        Get.find<CheckoutController>().selectedTips != -1
        ? AppConstants.tips[Get.find<CheckoutController>().selectedTips]
        : '';
  }

  void _setSinglePaymentActive(num totalPrice) {
    final checkoutController = Get.find<CheckoutController>();
    if (checkoutController.paymentMethodIndex == -1) {
      List<_AvailablePaymentOption> options = _getAvailablePaymentOptions(
        totalPrice,
      );
      if (options.length == 1) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && checkoutController.paymentMethodIndex == -1) {
            _autoSelectPaymentOption(options.first);
          }
        });
      }
    }
  }

  @override
  void dispose() {
    super.dispose();

    guestContactPersonNameController.dispose();
    guestContactPersonNumberController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Module? module =
        Get.find<SplashController>().configModel?.moduleConfig?.module ?? Module();
    bool guestCheckoutPermission =
        AuthHelper.isGuestLoggedIn() &&
        (Get.find<SplashController>().configModel?.guestCheckoutStatus ?? false);
    bool isLoggedIn = AuthHelper.isLoggedIn();
    bool isGuestLoggedIn = AuthHelper.isGuestLoggedIn();

    return Scaffold(
      appBar: CustomAppBar(title: 'checkout'.tr),
      endDrawer: const MenuDrawer(),
      endDrawerEnableOpenDragGesture: false,
      body: guestCheckoutPermission || AuthHelper.isLoggedIn()
          ? GetBuilder<SplashController>(
              builder: (splashController) {
                return GetBuilder<CheckoutController>(
                  builder: (checkoutController) {
                    if (!checkoutController.isLoading && _isSubmittingOrder) {
                      _isSubmittingOrder = false;
                    }
                    address = _getAddressList(
                      addressList: Get.find<AddressController>().addressList,
                      store: checkoutController.store,
                    );
                    List<DropdownItem<int>> addressList =
                        _getDropdownAddressList(
                          context: context,
                          address: address,
                          store: checkoutController.store,
                        );

                    if (address.isNotEmpty &&
                        !checkoutController.isSmartAddressChecked &&
                        !widget.fromCart) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        checkoutController.checkSmartAddressSelection(address);
                      });
                    }

                    AddressModel? selectedAddress;
                    if (isGuestLoggedIn) {
                      selectedAddress =
                          (checkoutController.guestAddress ??
                          AddressHelper.getUserAddressFromSharedPref());
                    } else {
                      if (address.isNotEmpty &&
                          checkoutController.addressIndex != null &&
                          checkoutController.addressIndex! >= 0 &&
                          checkoutController.addressIndex! < address.length) {
                        selectedAddress =
                            address[checkoutController.addressIndex!];
                      } else {
                        AddressModel? currentPrefAddress =
                            AddressHelper.getUserAddressFromSharedPref();
                        if (currentPrefAddress != null && address.isNotEmpty) {
                          int foundIdx = address.indexWhere(
                            (element) =>
                                (element.id != null &&
                                    currentPrefAddress.id != null &&
                                    element.id == currentPrefAddress.id) ||
                                (element.latitude ==
                                        currentPrefAddress.latitude &&
                                    element.longitude ==
                                        currentPrefAddress.longitude),
                          );
                          if (foundIdx != -1) {
                            selectedAddress = address[foundIdx];
                            checkoutController.setAddressIndex(
                              foundIdx,
                              isUpdate: false,
                            );
                          }
                        }
                      }
                      selectedAddress ??=
                          AddressHelper.getUserAddressFromSharedPref();
                    }

                    bool todayClosed = false;
                    bool tomorrowClosed = false;
                    Pivot? moduleData = _getModuleData(
                      store: checkoutController.store,
                      address: selectedAddress,
                    );
                    _isCashOnDeliveryActive = _checkCODActive(
                      store: checkoutController.store,
                      address: selectedAddress,
                    );
                    _isDigitalPaymentActive = _checkDigitalPaymentActive(
                      store: checkoutController.store,
                      address: selectedAddress,
                    );
                    _isOfflinePaymentActive =
                        Get.find<SplashController>()
                            .configModel!
                            .offlinePaymentStatus! &&
                        _checkZoneOfflinePaymentOnOff(
                          addressModel: selectedAddress,
                          checkoutController: checkoutController,
                        );
                    if (checkoutController.store != null) {
                      todayClosed = checkoutController.isStoreClosed(
                        true,
                        checkoutController.store!.active!,
                        checkoutController.store!.schedules,
                      );
                      tomorrowClosed = checkoutController.isStoreClosed(
                        false,
                        checkoutController.store!.active!,
                        checkoutController.store!.schedules,
                      );
                      _taxPercent = checkoutController.store!.tax;
                    }
                    _taxPercent = _taxPercent ??
                        checkoutController.store?.tax ??
                        Get.find<StoreController>().cartStore?.tax ??
                        Get.find<StoreController>().store?.tax ??
                        0;
                    return GetBuilder<CouponController>(
                      builder: (couponController) {
                        num? maxCodOrderAmount;

                        if (checkoutController.store != null &&
                            checkoutController.store!.selfDeliverySystem == 1 &&
                            checkoutController.store!.maximumCodOrderAmount !=
                                null) {
                          maxCodOrderAmount =
                              checkoutController.store!.maximumCodOrderAmount;
                        } else if (moduleData != null) {
                          maxCodOrderAmount = moduleData.maximumCodOrderAmount;
                        }
                        num price = _calculatePrice(
                          store: checkoutController.store,
                          cartList: _cartList,
                        );
                        num addOns = _calculateAddonsPrice(
                          store: checkoutController.store,
                          cartList: _cartList,
                        );

                        num variations = _calculateVariationPrice(
                          store: checkoutController.store,
                          cartList: _cartList,
                          calculateWithoutDiscount: true,
                        );

                        num? discount = _calculateDiscount(
                          store: checkoutController.store,
                          cartList: _cartList,
                          price: price,
                          addOns: addOns,
                        );

                        num couponDiscount = PriceConverter.toFixed(
                          couponController.discount!,
                        );

                        bool taxIncluded =
                            Get.find<SplashController>()
                                .configModel!
                                .taxIncluded ==
                            1;

                        num subTotal = _calculateSubTotal(
                          price: price,
                          addOns: addOns,
                          variations: variations,
                          cartList: _cartList,
                        );

                        num referralDiscount = _calculateReferralDiscount(
                          subTotal,
                          discount,
                          couponDiscount,
                        );

                        num orderAmount = _calculateOrderAmount(
                          price: price,
                          variations: variations,
                          discount: discount,
                          addOns: addOns,
                          couponDiscount: couponDiscount,
                          cartList: _cartList,
                          referralDiscount: referralDiscount,
                        );

                        num effectiveTaxPercent = _taxPercent ??
                            checkoutController.store?.tax ??
                            Get.find<StoreController>().cartStore?.tax ??
                            Get.find<StoreController>().store?.tax ??
                            0;

                        num tax = _calculateTax(
                          taxIncluded: taxIncluded,
                          orderAmount: orderAmount,
                          taxPercent: effectiveTaxPercent,
                        );

                        num additionalCharge =
                            Get.find<SplashController>()
                                .configModel!
                                .additionalChargeStatus!
                            ? Get.find<SplashController>()
                                  .configModel!
                                  .additionCharge!
                            : 0;

                        num originalCharge = _calculateOriginalDeliveryCharge(
                          store: checkoutController.store,
                          address:
                              selectedAddress ??
                              AddressHelper.getUserAddressFromSharedPref(),
                          distance: checkoutController.distance,
                          extraCharge: checkoutController.extraCharge,
                        )..printWithName("here original Charge");
                        num deliveryCharge = _calculateDeliveryCharge(
                          store: checkoutController.store,
                          address:
                              selectedAddress ??
                              AddressHelper.getUserAddressFromSharedPref(),
                          distance: checkoutController.distance,
                          extraCharge: checkoutController.extraCharge,
                          orderType: checkoutController.orderType!,
                          orderAmount: orderAmount,
                        )..printWithName("here delivery charge");

                        if (checkoutController.orderType == 'take_away') {
                          deliveryCharge = 0;
                          _deliveryChargeForView = 'free'.tr;
                        } else if (checkoutController.isAddressLoading ||
                            (checkoutController.distance == null ||
                                checkoutController.distance == -1)) {
                          if (_lastDeliveryCharge != null &&
                              _lastDeliveryCharge != -1) {
                            deliveryCharge = _lastDeliveryCharge!;
                            _deliveryChargeForView =
                                _lastDeliveryChargeView ??
                                PriceConverter.convertPrice(deliveryCharge);
                          } else {
                            _deliveryChargeForView = 'calculating'.tr;
                            deliveryCharge = -1;
                          }
                        } else if (checkoutController.store != null) {
                          _deliveryChargeForView =
                              (checkoutController.orderType == 'delivery'
                                  ? deliveryCharge == 0
                                  : true)
                              ? 'free'.tr
                              : deliveryCharge != -1
                              ? PriceConverter.convertPrice(deliveryCharge)
                              : 'calculating'.tr;
                          if (deliveryCharge != -1) {
                            _lastDeliveryCharge = deliveryCharge;
                            _lastDeliveryChargeView = _deliveryChargeForView;
                          }
                        }

                        num extraPackagingCharge =
                            _calculateExtraPackagingCharge(checkoutController);

                        num total = _calculateTotal(
                          subTotal: subTotal,
                          deliveryCharge: deliveryCharge,
                          discount: discount,
                          couponDiscount: couponDiscount,
                          taxIncluded: taxIncluded,
                          tax: tax,
                          orderType: checkoutController.orderType!,
                          tips: checkoutController.tips,
                          additionalCharge: additionalCharge,
                          extraPackagingCharge: extraPackagingCharge,
                        );

                        bool isPrescriptionRequired =
                            _checkPrescriptionRequired();

                        total = total - referralDiscount;

                        checkoutController.setTotalAmount(
                          total -
                              (checkoutController.isPartialPay
                                  ? Get.find<ProfileController>()
                                        .userInfoModel!
                                        .walletBalance!
                                  : 0),
                        );

                        if (_payableAmount !=
                                checkoutController.viewTotalPrice &&
                            checkoutController.distance != null &&
                            isLoggedIn) {
                          _payableAmount = checkoutController.viewTotalPrice;
                          showCashBackSnackBar();
                        }

                        _setSinglePaymentActive(total);

                        return (checkoutController.store != null)
                            ? Column(
                                children: [
                                  ResponsiveHelper.isDesktop(context)
                                      ? Container(
                                          height: 64,
                                          color: Theme.of(context).primaryColor
                                              .withValues(alpha: 0.10),
                                          child: Center(
                                            child: Text(
                                              'checkout'.tr,
                                              style: robotoMedium,
                                            ),
                                          ),
                                        )
                                      : const SizedBox(),
                                  Expanded(
                                    child: RefreshIndicator(
                                      onRefresh: () async {
                                        await initCall();
                                      },
                                      child: SingleChildScrollView(
                                        controller: _scrollController,
                                        physics:
                                            const AlwaysScrollableScrollPhysics(
                                              parent: ClampingScrollPhysics(),
                                            ),
                                        child: FooterView(
                                          minHeight: 0,
                                          child: SizedBox(
                                            width: Dimensions.webMaxWidth,
                                            child:
                                                ResponsiveHelper.isDesktop(
                                                  context,
                                                )
                                                ? Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                          top: Dimensions
                                                              .paddingSizeLarge,
                                                        ),
                                                    child: Row(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Expanded(
                                                          flex: 6,
                                                          child: TopSection(
                                                            checkoutController:
                                                                checkoutController,
                                                            charge:
                                                                originalCharge,
                                                            deliveryCharge:
                                                                deliveryCharge,
                                                            addressList:
                                                                addressList,
                                                            tomorrowClosed:
                                                                tomorrowClosed,
                                                            todayClosed:
                                                                todayClosed,
                                                            module: module,
                                                            price: price,
                                                            discount: discount,
                                                            addOns: addOns,
                                                            address: address,
                                                            cartList: _cartList,
                                                            isCashOnDeliveryActive:
                                                                _isCashOnDeliveryActive!,
                                                            isDigitalPaymentActive:
                                                                _isDigitalPaymentActive!,
                                                            isWalletActive:
                                                                _isWalletActive,
                                                            storeId:
                                                                widget.storeId,
                                                            total: total,
                                                            isOfflinePaymentActive:
                                                                _isOfflinePaymentActive,
                                                            guestNameTextEditingController:
                                                                guestContactPersonNameController,
                                                            guestNumberTextEditingController:
                                                                guestContactPersonNumberController,
                                                            guestNumberNode:
                                                                guestNumberNode,
                                                            guestEmailController:
                                                                guestEmailController,
                                                            guestEmailNode:
                                                                guestEmailNode,
                                                            tooltipController1:
                                                                tooltipController1,
                                                            tooltipController2:
                                                                tooltipController2,
                                                            dmTipsTooltipController:
                                                                tooltipController3,
                                                            guestPasswordController:
                                                                guestPasswordController,
                                                            guestConfirmPasswordController:
                                                                guestConfirmPasswordController,
                                                            guestPasswordNode:
                                                                guestPasswordNode,
                                                            guestConfirmPasswordNode:
                                                                guestConfirmPasswordNode,
                                                            variationPrice:
                                                                isPassedVariationPrice
                                                                ? variations
                                                                : 0,
                                                            deliveryChargeForView:
                                                                _deliveryChargeForView,
                                                            badWeatherCharge:
                                                                badWeatherChargeForToolTip,
                                                            extraChargeForToolTip:
                                                                extraChargeForToolTip,
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                          width: Dimensions
                                                              .paddingSizeLarge,
                                                        ),
                                                        Expanded(
                                                          flex: 4,
                                                          child: BottomSection(
                                                            checkoutController:
                                                                checkoutController,
                                                            total: total,
                                                            module: module!,
                                                            subTotal: subTotal,
                                                            discount: discount,
                                                            couponController:
                                                                couponController,
                                                            taxIncluded:
                                                                taxIncluded,
                                                            tax: tax,
                                                            deliveryCharge:
                                                                deliveryCharge,
                                                            todayClosed:
                                                                todayClosed,
                                                            tomorrowClosed:
                                                                tomorrowClosed,
                                                            orderAmount:
                                                                orderAmount,
                                                            maxCodOrderAmount:
                                                                maxCodOrderAmount,
                                                            storeId:
                                                                widget.storeId,
                                                            taxPercent:
                                                                _taxPercent,
                                                            price: price,
                                                            addOns: addOns,
                                                            isPrescriptionRequired:
                                                                isPrescriptionRequired,
                                                            checkoutButton: _orderPlaceButton(
                                                              checkoutController,
                                                              todayClosed,
                                                              tomorrowClosed,
                                                              orderAmount,
                                                              deliveryCharge,
                                                              tax,
                                                              discount,
                                                              total,
                                                              maxCodOrderAmount,
                                                              isPrescriptionRequired,
                                                            ),
                                                            referralDiscount:
                                                                referralDiscount,
                                                            variationPrice:
                                                                isPassedVariationPrice
                                                                ? variations
                                                                : 0,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  )
                                                : Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      TopSection(
                                                        checkoutController:
                                                            checkoutController,
                                                        charge: originalCharge,
                                                        deliveryCharge:
                                                            deliveryCharge,
                                                        addressList:
                                                            addressList,
                                                        tomorrowClosed:
                                                            tomorrowClosed,
                                                        todayClosed:
                                                            todayClosed,
                                                        module: module,
                                                        price: price,
                                                        discount: discount,
                                                        addOns: addOns,
                                                        address: address,
                                                        cartList: _cartList,
                                                        isCashOnDeliveryActive:
                                                            _isCashOnDeliveryActive!,
                                                        isDigitalPaymentActive:
                                                            _isDigitalPaymentActive!,
                                                        isWalletActive:
                                                            _isWalletActive,
                                                        storeId: widget.storeId,
                                                        total: total,
                                                        isOfflinePaymentActive:
                                                            _isOfflinePaymentActive,
                                                        guestNameTextEditingController:
                                                            guestContactPersonNameController,
                                                        guestNumberTextEditingController:
                                                            guestContactPersonNumberController,
                                                        guestNumberNode:
                                                            guestNumberNode,
                                                        guestEmailController:
                                                            guestEmailController,
                                                        guestEmailNode:
                                                            guestEmailNode,
                                                        tooltipController1:
                                                            tooltipController1,
                                                        tooltipController2:
                                                            tooltipController2,
                                                        dmTipsTooltipController:
                                                            tooltipController3,
                                                        guestPasswordController:
                                                            guestPasswordController,
                                                        guestConfirmPasswordController:
                                                            guestConfirmPasswordController,
                                                        guestPasswordNode:
                                                            guestPasswordNode,
                                                        guestConfirmPasswordNode:
                                                            guestConfirmPasswordNode,
                                                        variationPrice:
                                                            isPassedVariationPrice
                                                            ? variations
                                                            : 0,
                                                        deliveryChargeForView:
                                                            _deliveryChargeForView,
                                                        badWeatherCharge:
                                                            badWeatherChargeForToolTip,
                                                        extraChargeForToolTip:
                                                            extraChargeForToolTip,
                                                      ),
                                                      BottomSection(
                                                        checkoutController:
                                                            checkoutController,
                                                        total: total,
                                                        module: module!,
                                                        subTotal: subTotal,
                                                        discount: discount,
                                                        couponController:
                                                            couponController,
                                                        taxIncluded:
                                                            taxIncluded,
                                                        tax: tax,
                                                        deliveryCharge:
                                                            deliveryCharge,
                                                        todayClosed:
                                                            todayClosed,
                                                        tomorrowClosed:
                                                            tomorrowClosed,
                                                        orderAmount:
                                                            orderAmount,
                                                        maxCodOrderAmount:
                                                            maxCodOrderAmount,
                                                        storeId: widget.storeId,
                                                        taxPercent: _taxPercent,
                                                        price: price,
                                                        addOns: addOns,
                                                        isPrescriptionRequired:
                                                            isPrescriptionRequired,
                                                        checkoutButton:
                                                            _orderPlaceButton(
                                                              checkoutController,
                                                              todayClosed,
                                                              tomorrowClosed,
                                                              orderAmount,
                                                              deliveryCharge,
                                                              tax,
                                                              discount,
                                                              total,
                                                              maxCodOrderAmount,
                                                              isPrescriptionRequired,
                                                            ),
                                                        referralDiscount:
                                                            referralDiscount,
                                                        variationPrice:
                                                            isPassedVariationPrice
                                                            ? variations
                                                            : 0,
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
                                      : Container(
                                          decoration: BoxDecoration(
                                            color: Theme.of(context).cardColor,
                                            border: Border(
                                              top: BorderSide(
                                                color: Theme.of(context)
                                                    .hintColor
                                                    .withValues(alpha: 0.1),
                                                width: 0.5,
                                              ),
                                            ),
                                          ),
                                          child: Column(
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: Dimensions
                                                          .paddingSizeLarge,
                                                      vertical: Dimensions
                                                          .paddingSizeExtraSmall,
                                                    ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      mainAxisSize: MainAxisSize.min,
                                                      children: [
                                                        Text(
                                                          checkoutController
                                                                  .isPartialPay
                                                              ? 'due_payment'.tr
                                                              : 'total_amount'.tr,
                                                          style: robotoMedium
                                                              .copyWith(
                                                                fontSize: Dimensions
                                                                    .fontSizeLarge,
                                                                color: Theme.of(
                                                                  context,
                                                                ).primaryColor,
                                                              ),
                                                        ),
                                                        if (taxIncluded && tax > 0)
                                                          Text(
                                                            '(${'vat_included'.tr})',
                                                            style: robotoRegular
                                                                .copyWith(
                                                                  fontSize: Dimensions
                                                                      .fontSizeExtraSmall,
                                                                  color: Theme.of(
                                                                    context,
                                                                  ).primaryColor,
                                                                ),
                                                          ),
                                                      ],
                                                    ),
                                                    ((checkoutController.viewTotalPrice ==
                                                                    null ||
                                                                checkoutController
                                                                        .viewTotalPrice ==
                                                                    0) &&
                                                            (checkoutController
                                                                        .distance ==
                                                                    -1 ||
                                                                checkoutController
                                                                    .isAddressLoading))
                                                        ? Text(
                                                            'calculating'.tr,
                                                            style: robotoMedium.copyWith(
                                                              fontSize: Dimensions
                                                                  .fontSizeLarge,
                                                              color: Theme.of(
                                                                context,
                                                              ).primaryColor,
                                                            ),
                                                          )
                                                        : PriceConverter.convertAnimationPrice(
                                                            checkoutController
                                                                .viewTotalPrice,
                                                            textStyle: robotoMedium
                                                                .copyWith(
                                                                  fontSize:
                                                                      Dimensions
                                                                          .fontSizeLarge,
                                                                  color: Theme.of(
                                                                    context,
                                                                  ).primaryColor,
                                                                ),
                                                          ),
                                                  ],
                                                ),
                                              ),
                                              _orderPlaceButton(
                                                checkoutController,
                                                todayClosed,
                                                tomorrowClosed,
                                                orderAmount,
                                                deliveryCharge,
                                                tax,
                                                discount,
                                                total,
                                                maxCodOrderAmount,
                                                isPrescriptionRequired,
                                              ),
                                            ],
                                          ),
                                        ),
                                ],
                              )
                            : const CheckoutScreenShimmerView();
                      },
                    );
                  },
                );
              },
            )
          : NotLoggedInScreen(
              callBack: (value) {
                initCall();
                setState(() {});
              },
            ),
    );
  }

  Widget _orderPlaceButton(
    CheckoutController checkoutController,
    bool todayClosed,
    bool tomorrowClosed,
    num orderAmount,
    num? deliveryCharge,
    num tax,
    num? discount,
    num total,
    num? maxCodOrderAmount,
    bool isPrescriptionRequired,
  ) {
    return Container(
      width: Dimensions.webMaxWidth,
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(
        vertical: Dimensions.paddingSizeSmall,
        horizontal: Dimensions.paddingSizeLarge,
      ),
      child: SafeArea(
        child: GetBuilder<CheckoutController>(
          builder: (controller) {
            bool buttonLoading =
                _isSubmittingOrder ||
                controller.isLoading ||
                controller.isWaitingForDhamen ||
                (controller.orderType != 'take_away' &&
                    (controller.isAddressLoading || controller.distance == -1));
            return CustomButton(
              isLoading: buttonLoading,
              buttonText: 'place_order'.tr,
              onPressed: (controller.acceptTerms && !buttonLoading)
                  ? () => _placeOrderAction(
                      checkoutController: controller,
                      todayClosed: todayClosed,
                      tomorrowClosed: tomorrowClosed,
                      orderAmount: orderAmount,
                      deliveryCharge: deliveryCharge,
                      tax: tax,
                      discount: discount,
                      total: total,
                      maxCodOrderAmount: maxCodOrderAmount,
                      isPrescriptionRequired: isPrescriptionRequired,
                      context: context,
                    )
                  : null,
            );
          },
        ),
      ),
    );
  }

  void _placeOrderAction({
    required CheckoutController checkoutController,
    required bool todayClosed,
    required bool tomorrowClosed,
    required num orderAmount,
    required num? deliveryCharge,
    required num tax,
    required num? discount,
    required num total,
    required num? maxCodOrderAmount,
    required bool isPrescriptionRequired,
    required BuildContext context,
  }) {
    if (_isSubmittingOrder || checkoutController.isLoading) {
      return;
    }
    bool isAvailable = true;
    DateTime scheduleStartDate = DateTime.now();
    DateTime scheduleEndDate = DateTime.now();
    bool isGuestLogIn = AuthHelper.isGuestLoggedIn();
    if (checkoutController.timeSlots == null ||
        checkoutController.timeSlots!.isEmpty) {
      isAvailable = false;
    } else {
      DateTime date = checkoutController.selectedDateSlot == 0
          ? DateTime.now()
          : DateTime.now().add(const Duration(days: 1));
      DateTime startTime = checkoutController
          .timeSlots![checkoutController.selectedTimeSlot]
          .startTime!;
      DateTime endTime = checkoutController
          .timeSlots![checkoutController.selectedTimeSlot]
          .endTime!;
      scheduleStartDate = DateTime(
        date.year,
        date.month,
        date.day,
        startTime.hour,
        startTime.minute + 1,
      );
      scheduleEndDate = DateTime(
        date.year,
        date.month,
        date.day,
        endTime.hour,
        endTime.minute + 1,
      );
      if (_cartList != null) {
        for (CartModel? cart in _cartList!) {
          if (!DateConverter.isAvailable(
                cart!.item!.availableTimeStarts,
                cart.item!.availableTimeEnds,
                time: checkoutController.store!.scheduleOrder!
                    ? scheduleStartDate
                    : null,
              ) &&
              !DateConverter.isAvailable(
                cart.item!.availableTimeStarts,
                cart.item!.availableTimeEnds,
                time: checkoutController.store!.scheduleOrder!
                    ? scheduleEndDate
                    : null,
              )) {
            isAvailable = false;
            break;
          }
        }
      }
    }

    // Auto-select if only 1 payment method is available in the store/app
    if (checkoutController.paymentMethodIndex == -1) {
      List<_AvailablePaymentOption> availableOptions =
          _getAvailablePaymentOptions(total);
      if (availableOptions.length == 1) {
        _autoSelectPaymentOption(availableOptions.first);
      }
    }

    if (isGuestLogIn &&
        checkoutController.guestAddress == null &&
        checkoutController.orderType != 'take_away') {
      showCustomSnackBar('please_setup_your_delivery_address_first'.tr);
    } else if (isGuestLogIn &&
        checkoutController.orderType == 'take_away' &&
        guestContactPersonNameController.text.isEmpty) {
      showCustomSnackBar('please_enter_contact_person_name'.tr);
    } else if (isGuestLogIn &&
        checkoutController.orderType == 'take_away' &&
        guestContactPersonNumberController.text.isEmpty) {
      showCustomSnackBar('please_enter_contact_person_number'.tr);
    } else if (isGuestLogIn &&
        checkoutController.orderType == 'take_away' &&
        guestEmailController.text.isEmpty) {
      showCustomSnackBar('please_enter_contact_person_email'.tr);
    } else if (isGuestLogIn &&
        checkoutController.isCreateAccount &&
        guestPasswordController.text.isEmpty) {
      showCustomSnackBar('enter_password'.tr);
    } else if (isGuestLogIn &&
        checkoutController.isCreateAccount &&
        guestConfirmPasswordController.text.isEmpty) {
      showCustomSnackBar('enter_confirm_password'.tr);
    } else if (isGuestLogIn &&
        checkoutController.isCreateAccount &&
        (guestPasswordController.text != guestConfirmPasswordController.text)) {
      showCustomSnackBar('confirm_password_does_not_matched'.tr);
    } else if (isPrescriptionRequired &&
        checkoutController.pickedPrescriptions.isEmpty) {
      showCustomSnackBar('you_must_upload_prescription_for_this_order'.tr);
    } else if (checkoutController.paymentMethodIndex == -1) {
      setState(() {
        _isSubmittingOrder = false;
      });
      List<_AvailablePaymentOption> availableOptions =
          _getAvailablePaymentOptions(total);
      if (availableOptions.isEmpty) {
        showCustomSnackBar('no_payment_method_is_enabled'.tr);
      } else {
        void onSelectAndPlaceOrder() {
          _placeOrderAction(
            checkoutController: checkoutController,
            todayClosed: todayClosed,
            tomorrowClosed: tomorrowClosed,
            orderAmount: orderAmount,
            deliveryCharge: deliveryCharge,
            tax: tax,
            discount: discount,
            total: total,
            maxCodOrderAmount: maxCodOrderAmount,
            isPrescriptionRequired: isPrescriptionRequired,
            context: context,
          );
        }

        if (ResponsiveHelper.isDesktop(context)) {
          Get.dialog(
            Dialog(
              backgroundColor: Colors.transparent,
              child: PaymentMethodBottomSheet(
                isCashOnDeliveryActive: _isCashOnDeliveryActive!,
                isDigitalPaymentActive: _isDigitalPaymentActive!,
                isWalletActive: _isWalletActive,
                storeId: widget.storeId,
                totalPrice: total,
                isOfflinePaymentActive: _isOfflinePaymentActive,
                buttonText: 'place_order'.tr,
                onSelectPayment: onSelectAndPlaceOrder,
              ),
            ),
          );
        } else {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (con) => PaymentMethodBottomSheet(
              isCashOnDeliveryActive: _isCashOnDeliveryActive!,
              isDigitalPaymentActive: _isDigitalPaymentActive!,
              isWalletActive: _isWalletActive,
              storeId: widget.storeId,
              totalPrice: total,
              isOfflinePaymentActive: _isOfflinePaymentActive,
              buttonText: 'place_order'.tr,
              onSelectPayment: onSelectAndPlaceOrder,
            ),
          );
        }
      }
    } else if (!_isCashOnDeliveryActive! &&
        !_isDigitalPaymentActive! &&
        !_isWalletActive) {
      showCustomSnackBar('no_payment_method_is_enabled'.tr);
    } else if (orderAmount < checkoutController.store!.minimumOrder! &&
        widget.storeId == null) {
      showCustomSnackBar(
        '${'minimum_order_amount_is'.tr} ${checkoutController.store!.minimumOrder}',
      );
    } else if (checkoutController.tipController.text.isNotEmpty &&
        checkoutController.tipController.text != 'not_now' &&
        num.parse(checkoutController.tipController.text.trim()) < 0) {
      showCustomSnackBar('tips_can_not_be_negative'.tr);
    } else if ((checkoutController.selectedDateSlot == 0 && todayClosed) ||
        (checkoutController.selectedDateSlot == 1 && tomorrowClosed)) {
      showCustomSnackBar(
        Get.find<SplashController>()
                .configModel!
                .moduleConfig!
                .module!
                .showRestaurantText!
            ? 'restaurant_is_closed'.tr
            : 'store_is_closed'.tr,
      );
    } else if (checkoutController.paymentMethodIndex == 2 &&
        (checkoutController.digitalPaymentName?.toLowerCase().contains('elm') ==
                true ||
            checkoutController.digitalPaymentName?.toLowerCase().contains(
                  'dhamen',
                ) ==
                true ||
            checkoutController.digitalPaymentName?.toLowerCase().contains(
                  'apple',
                ) ==
                true) &&
        total <
            (Get.find<SplashController>().configModel?.minimumSdkAmt ?? 5)) {
      num minSdkAmt =
          Get.find<SplashController>().configModel?.minimumSdkAmt ?? 5;
      showCustomSnackBar(
        '${'minimum_elm_amount_msg'.tr} ${PriceConverter.convertPrice(minSdkAmt)}',
      );
    } else if (checkoutController.paymentMethodIndex == 0 &&
        _isCashOnDeliveryActive! &&
        maxCodOrderAmount != null &&
        maxCodOrderAmount != 0 &&
        (total > maxCodOrderAmount) &&
        widget.storeId == null) {
      showCustomSnackBar(
        '${'you_cant_order_more_then'.tr} ${PriceConverter.convertPrice(maxCodOrderAmount)} ${'in_cash_on_delivery'.tr}',
      );
    } else if (checkoutController.paymentMethodIndex != 0 &&
        widget.storeId != null) {
      showCustomSnackBar('payment_method_is_not_available'.tr);
    } else if (checkoutController.timeSlots == null ||
        checkoutController.timeSlots!.isEmpty) {
      if (checkoutController.store!.scheduleOrder!) {
        showCustomSnackBar('select_a_time'.tr);
      } else {
        showCustomSnackBar(
          Get.find<SplashController>()
                  .configModel!
                  .moduleConfig!
                  .module!
                  .showRestaurantText!
              ? 'restaurant_is_closed'.tr
              : 'store_is_closed'.tr,
        );
      }
    } else if (!isAvailable) {
      showCustomSnackBar(
        'one_or_more_products_are_not_available_for_this_selected_time'.tr,
      );
    } else if (checkoutController.orderType != 'take_away' &&
        (isGuestLogIn
            ? (checkoutController.guestAddress == null)
            : address.isEmpty)) {
      showCustomSnackBar('please_setup_your_delivery_address_first'.tr);
    } else if (checkoutController.orderType != 'take_away' &&
        checkoutController.distance == -1 &&
        deliveryCharge == -1) {
      showCustomSnackBar('delivery_fee_not_set_yet'.tr);
    } else if (widget.storeId != null &&
        checkoutController.pickedPrescriptions.isEmpty) {
      showCustomSnackBar('please_upload_your_prescription_images'.tr);
    } else if (!checkoutController.acceptTerms) {
      showCustomSnackBar(
        'please_accept_privacy_policy_trams_conditions_refund_policy_first'.tr,
      );
    } else {
      AddressModel? finalAddress = isGuestLogIn
          ? checkoutController.guestAddress
          : (address.isNotEmpty &&
                checkoutController.addressIndex != null &&
                checkoutController.addressIndex! < address.length &&
                checkoutController.addressIndex! >= 0)
          ? address[checkoutController.addressIndex!]
          : AddressHelper.getUserAddressFromSharedPref();

      if (isGuestLogIn && checkoutController.orderType == 'take_away') {
        String number =
            checkoutController.countryDialCode! +
            guestContactPersonNumberController.text;
        finalAddress = AddressModel(
          contactPersonName: guestContactPersonNameController.text,
          contactPersonNumber: number,
          address: AddressHelper.getUserAddressFromSharedPref()!.address,
          latitude: AddressHelper.getUserAddressFromSharedPref()!.latitude,
          longitude: AddressHelper.getUserAddressFromSharedPref()!.longitude,
          zoneId: AddressHelper.getUserAddressFromSharedPref()!.zoneId,
          email: guestEmailController.text,
        );
      }

      if (finalAddress == null && checkoutController.orderType == 'take_away') {
        finalAddress = AddressHelper.getUserAddressFromSharedPref();
        if (finalAddress == null) {
          finalAddress = AddressModel(
            address: checkoutController.store?.address ?? '',
            latitude: checkoutController.store?.latitude ?? '0',
            longitude: checkoutController.store?.longitude ?? '0',
            contactPersonName:
                Get.find<ProfileController>().userInfoModel != null
                ? '${(Get.find<ProfileController>().userInfoModel!.fName == null || Get.find<ProfileController>().userInfoModel!.fName == 'null') ? '' : Get.find<ProfileController>().userInfoModel!.fName!} ${(Get.find<ProfileController>().userInfoModel!.lName == null || Get.find<ProfileController>().userInfoModel!.lName == 'null') ? '' : Get.find<ProfileController>().userInfoModel!.lName!}'
                      .trim()
                : '',
            contactPersonNumber:
                Get.find<ProfileController>().userInfoModel?.phone ?? '',
          );
        }
      }

      if (!isGuestLogIn &&
          finalAddress != null &&
          (finalAddress.contactPersonNumber == 'null' ||
              finalAddress.contactPersonNumber == null)) {
        finalAddress.contactPersonNumber =
            Get.find<ProfileController>().userInfoModel?.phone;
      }

      if (widget.storeId == null) {
        List<OnlineCart> carts = [];
        for (int index = 0; index < _cartList!.length; index++) {
          CartModel cart = _cartList![index]!;
          List<int?> addOnIdList = [];
          List<int?> addOnQtyList = [];
          for (var addOn in cart.addOnIds!) {
            addOnIdList.add(addOn.id);
            addOnQtyList.add(addOn.quantity);
          }

          List<OrderVariation> variations = [];
          if (Get.find<SplashController>()
              .getModuleConfig(cart.item!.moduleType)
              .newVariation!) {
            for (int i = 0; i < cart.item!.foodVariations!.length; i++) {
              if (cart.foodVariations![i].contains(true)) {
                variations.add(
                  OrderVariation(
                    name: cart.item!.foodVariations![i].name,
                    values: OrderVariationValue(label: []),
                  ),
                );
                for (
                  int j = 0;
                  j < cart.item!.foodVariations![i].variationValues!.length;
                  j++
                ) {
                  if (cart.foodVariations![i][j]!) {
                    variations[variations.length - 1].values!.label!.add(
                      cart.item!.foodVariations![i].variationValues![j].level,
                    );
                  }
                }
              }
            }
          }
          carts.add(
            OnlineCart(
              cart.id,
              cart.item!.id,
              cart.isCampaign! ? cart.item!.id : null,
              cart.discountedPrice.toString(),
              '',
              Get.find<SplashController>()
                      .getModuleConfig(cart.item!.moduleType)
                      .newVariation!
                  ? null
                  : cart.variation,
              Get.find<SplashController>()
                      .getModuleConfig(cart.item!.moduleType)
                      .newVariation!
                  ? variations
                  : null,
              cart.quantity,
              addOnIdList,
              cart.addOns,
              addOnQtyList,
              'Item',
              itemType: !widget.fromCart ? "AppModelsItemCampaign" : null,
            ),
          );
        }

        PlaceOrderBodyModel placeOrderBody = PlaceOrderBodyModel(
          cart: carts,
          couponDiscountAmount: Get.find<CouponController>().discount,
          distance: checkoutController.distance,
          scheduleAt: !checkoutController.store!.scheduleOrder!
              ? null
              : (checkoutController.selectedDateSlot == 0 &&
                    checkoutController.selectedTimeSlot == 0)
              ? null
              : DateConverter.dateToDateAndTime(scheduleEndDate),
          orderAmount: total,
          orderNote: checkoutController.noteController.text,
          orderType: checkoutController.orderType,
          paymentMethod: checkoutController.paymentMethodIndex == 0
              ? 'cash_on_delivery'
              : checkoutController.paymentMethodIndex == 1
              ? 'wallet'
              : checkoutController.paymentMethodIndex == 2
              ? 'digital_payment'
              : 'offline_payment',
          couponCode:
              (Get.find<CouponController>().discount! > 0 ||
                  (Get.find<CouponController>().coupon != null &&
                      Get.find<CouponController>().freeDelivery))
              ? Get.find<CouponController>().coupon!.code
              : null,
          storeId: _cartList![0]!.item!.storeId,
          address: finalAddress!.address,
          latitude: finalAddress.latitude,
          longitude: finalAddress.longitude,
          senderZoneId: null,
          addressType: finalAddress.addressType,
          contactPersonName:
              finalAddress.contactPersonName ??
              '${Get.find<ProfileController>().userInfoModel!.fName} '
                  '${Get.find<ProfileController>().userInfoModel!.lName}',
          contactPersonNumber:
              finalAddress.contactPersonNumber ??
              Get.find<ProfileController>().userInfoModel!.phone,
          streetNumber: isGuestLogIn
              ? finalAddress.streetNumber ?? ''
              : checkoutController.streetNumberController.text.trim(),
          house: isGuestLogIn
              ? finalAddress.house ?? ''
              : checkoutController.houseController.text.trim(),
          floor: isGuestLogIn
              ? finalAddress.floor ?? ''
              : checkoutController.floorController.text.trim(),
          discountAmount: discount,
          taxAmount: tax,
          receiverDetails: null,
          parcelCategoryId: null,
          chargePayer: null,
          dmTips:
              (checkoutController.orderType == 'take_away' ||
                  checkoutController.tipController.text == 'not_now')
              ? ''
              : checkoutController.tipController.text.trim(),
          cutlery: Get.find<CartController>().addCutlery ? 1 : 0,
          unavailableItemNote:
              Get.find<CartController>().notAvailableIndex != -1
              ? Get.find<CartController>()
                    .notAvailableList[Get.find<CartController>()
                    .notAvailableIndex]
              : '',
          deliveryInstruction: checkoutController.selectedInstruction != -1
              ? AppConstants.deliveryInstructionList[checkoutController
                    .selectedInstruction]
              : '',
          partialPayment: checkoutController.isPartialPay ? 1 : 0,
          guestId: isGuestLogIn ? int.parse(AuthHelper.getGuestId()) : 0,
          isBuyNow: widget.fromCart ? 0 : 1,
          guestEmail: isGuestLogIn ? finalAddress.email : null,
          extraPackagingAmount: Get.find<CartController>().needExtraPackage
              ? checkoutController.store!.extraPackagingAmount
              : 0,
          createNewUser: checkoutController.isCreateAccount ? 1 : 0,
          password: guestPasswordController.text,
        );

        if (checkoutController.paymentMethodIndex == 3) {
          Get.toNamed(
            RouteHelper.getOfflinePaymentScreen(
              placeOrderBody: placeOrderBody,
              zoneId: checkoutController.store!.zoneId,
              total: checkoutController.viewTotalPrice!,
              maxCodOrderAmount: maxCodOrderAmount,
              fromCart: widget.fromCart,
              isCodActive: _isCashOnDeliveryActive,
              forParcel: false,
            ),
          );
        } else {
          setState(() {
            _isSubmittingOrder = true;
          });
          checkoutController
              .placeOrder(
                placeOrderBody,
                checkoutController.store!.zoneId,
                total,
                maxCodOrderAmount,
                widget.fromCart,
                _isCashOnDeliveryActive!,
                checkoutController.pickedPrescriptions,
              )
              .then((orderID) {
                if (mounted && (orderID.isEmpty || orderID == '-1')) {
                  setState(() {
                    _isSubmittingOrder = false;
                  });
                }
              });
        }
      } else {
        setState(() {
          _isSubmittingOrder = true;
        });
        checkoutController
            .placePrescriptionOrder(
              widget.storeId,
              checkoutController.store!.zoneId,
              checkoutController.distance,
              finalAddress!.address!,
              finalAddress.longitude!,
              finalAddress.latitude!,
              checkoutController.noteController.text,
              checkoutController.pickedPrescriptions,
              (checkoutController.orderType == 'take_away' ||
                      checkoutController.tipController.text == 'not_now')
                  ? ''
                  : checkoutController.tipController.text.trim(),
              checkoutController.selectedInstruction != -1
                  ? AppConstants.deliveryInstructionList[checkoutController
                        .selectedInstruction]
                  : '',
              0,
              0,
              widget.fromCart,
              _isCashOnDeliveryActive!,
            )
            .then((_) {
              if (mounted && !checkoutController.isLoading) {
                setState(() {
                  _isSubmittingOrder = false;
                });
              }
            });
      }
    }
  }

  List<DropdownItem<int>> _getDropdownAddressList({
    required BuildContext context,
    required List<AddressModel> address,
    required Store? store,
  }) {
    List<DropdownItem<int>> dropDownAddressList = [];
    for (int index = 0; index < address.length; index++) {
      AddressModel item = address[index];
      bool inZone =
          store != null &&
          item.zoneIds != null &&
          item.zoneIds!.contains(store.zoneId);
      dropDownAddressList.add(
        DropdownItem<int>(
          value: index,
          child: SizedBox(
            width: context.width > Dimensions.webMaxWidth
                ? Dimensions.webMaxWidth - 50
                : context.width - 50,
            child: Row(
              children: [
                Expanded(
                  child: AddressWidget(
                    address: item,
                    fromAddress: false,
                    fromCheckout: true,
                  ),
                ),
                if (index == 0 && inZone && address.length > 1)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    margin: const EdgeInsets.only(left: 6),
                    decoration: BoxDecoration(
                      color: Colors.green.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(
                        Dimensions.radiusSmall,
                      ),
                    ),
                    child: Text(
                      'nearest'.tr,
                      style: robotoMedium.copyWith(
                        fontSize: Dimensions.fontSizeExtraSmall,
                        color: Colors.green,
                      ),
                    ),
                  ),
                if (!inZone)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    margin: const EdgeInsets.only(left: 6),
                    decoration: BoxDecoration(
                      color: Theme.of(
                        context,
                      ).colorScheme.error.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(
                        Dimensions.radiusSmall,
                      ),
                    ),
                    child: Text(
                      'out_of_coverage'.tr,
                      style: robotoRegular.copyWith(
                        fontSize: Dimensions.fontSizeExtraSmall,
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    }
    return dropDownAddressList;
  }

  List<AddressModel> _getAddressList({
    required List<AddressModel>? addressList,
    required Store? store,
  }) {
    List<AddressModel> address = [];
    if (addressList != null && addressList.isNotEmpty) {
      address.addAll(addressList);
    }
    AddressModel? userAddress = AddressHelper.getUserAddressFromSharedPref();
    if (userAddress != null) {
      bool exists = address.any(
        (element) =>
            (element.id != null &&
                userAddress.id != null &&
                element.id == userAddress.id) ||
            (element.latitude == userAddress.latitude &&
                element.longitude == userAddress.longitude),
      );
      if (!exists) {
        address.add(userAddress);
      }
    }

    if (address.isEmpty) return address;

    double? storeLat = double.tryParse(store?.latitude ?? '');
    double? storeLng = double.tryParse(store?.longitude ?? '');
    double? userLat = double.tryParse(userAddress?.latitude ?? '');
    double? userLng = double.tryParse(userAddress?.longitude ?? '');

    double? refLat = storeLat ?? userLat;
    double? refLng = storeLng ?? userLng;

    if (address.length > 1) {
      address.sort((a, b) {
        if (store?.zoneId != null) {
          bool aInZone =
              (a.zoneIds != null && a.zoneIds!.contains(store!.zoneId)) ||
              (a.zoneData != null &&
                  a.zoneData!.any((z) => z.id == store!.zoneId)) ||
              (a.zoneId == store!.zoneId);
          bool bInZone =
              (b.zoneIds != null && b.zoneIds!.contains(store!.zoneId)) ||
              (b.zoneData != null &&
                  b.zoneData!.any((z) => z.id == store!.zoneId)) ||
              (b.zoneId == store!.zoneId);
          if (aInZone && !bInZone) return -1;
          if (!aInZone && bInZone) return 1;
        }

        double? aLat = double.tryParse(a.latitude ?? '');
        double? aLng = double.tryParse(a.longitude ?? '');
        double? bLat = double.tryParse(b.latitude ?? '');
        double? bLng = double.tryParse(b.longitude ?? '');

        if (aLat == null || aLng == null) return 1;
        if (bLat == null || bLng == null) return -1;

        if (refLat != null && refLng != null) {
          double distA = Geolocator.distanceBetween(refLat, refLng, aLat, aLng);
          double distB = Geolocator.distanceBetween(refLat, refLng, bLat, bLng);
          return distA.compareTo(distB);
        }
        return 0;
      });
    }

    return address;
  }

  Pivot? _getModuleData({
    required Store? store,
    required AddressModel? address,
  }) {
    Pivot? moduleData;
    if (store != null && address != null) {
      for (ZoneData zData in address.zoneData ?? []) {
        for (Modules m in zData.modules ?? []) {
          final int? activeModuleId =
              Get.find<SplashController>().module?.id ??
              Get.find<SplashController>().cacheModule?.id;
          if (activeModuleId != null &&
              m.id == activeModuleId &&
              m.pivot?.zoneId == store.zoneId) {
            moduleData = m.pivot;
            break;
          }
        }
      }
    }
    return moduleData;
  }

  bool _checkCODActive({
    required Store? store,
    required AddressModel? address,
  }) {
    final bool configCOD =
        Get.find<SplashController>().configModel?.cashOnDelivery ?? false;
    if (!configCOD) {
      return false;
    }

    if (store == null) {
      return false;
    }

    if (store.cashPaymentPermission == 0) {
      return false;
    }

    final int? targetZoneId =
        store.zoneId ??
        address?.zoneId ??
        AddressHelper.getUserAddressFromSharedPref()?.zoneId;

    // 1. Check SplashController module.zones (most up-to-date from module API)
    final moduleZones = Get.find<SplashController>().module?.zones;
    if (moduleZones != null && moduleZones.isNotEmpty) {
      for (var mZone in moduleZones) {
        if (targetZoneId != null && mZone.id == targetZoneId) {
          return mZone.cashOnDelivery == true;
        }
      }
      if (address?.zoneId != null) {
        for (var mZone in moduleZones) {
          if (mZone.id == address!.zoneId) {
            return mZone.cashOnDelivery == true;
          }
        }
      }
    }

    // 2. Check selected address zoneData
    if (address?.zoneData != null && address!.zoneData!.isNotEmpty) {
      for (ZoneData zData in address.zoneData!) {
        if (targetZoneId != null && zData.id == targetZoneId) {
          return zData.cashOnDelivery == true;
        }
      }
    }

    // 3. Check local/sharedPref address zoneData
    final locAddress = AddressHelper.getUserAddressFromSharedPref();
    if (locAddress?.zoneData != null && locAddress!.zoneData!.isNotEmpty) {
      for (ZoneData zData in locAddress.zoneData!) {
        if (targetZoneId != null && zData.id == targetZoneId) {
          return zData.cashOnDelivery == true;
        }
      }
      if (address?.zoneId != null) {
        for (ZoneData zData in locAddress.zoneData!) {
          if (zData.id == address!.zoneId) {
            return zData.cashOnDelivery == true;
          }
        }
      }
    }

    // 4. Fallback checking if any zone is active
    if (address?.zoneData != null && address!.zoneData!.isNotEmpty) {
      return address.zoneData!.any((z) => z.cashOnDelivery == true);
    }
    if (locAddress?.zoneData != null && locAddress!.zoneData!.isNotEmpty) {
      return locAddress.zoneData!.any((z) => z.cashOnDelivery == true);
    }

    return configCOD;
  }

  bool _checkDigitalPaymentActive({
    required Store? store,
    required AddressModel? address,
  }) {
    final bool configDigital =
        Get.find<SplashController>().configModel?.digitalPayment ?? false;
    if (!configDigital) {
      return false;
    }

    if (store == null) {
      return false;
    }

    if (store.digitalPaymentPermission == 0) {
      return false;
    }

    final int? targetZoneId =
        store.zoneId ??
        address?.zoneId ??
        AddressHelper.getUserAddressFromSharedPref()?.zoneId;

    // 1. Check SplashController module.zones (most up-to-date from module API)
    final moduleZones = Get.find<SplashController>().module?.zones;
    if (moduleZones != null && moduleZones.isNotEmpty) {
      for (var mZone in moduleZones) {
        if (targetZoneId != null && mZone.id == targetZoneId) {
          return mZone.digitalPayment == true;
        }
      }
      if (address?.zoneId != null) {
        for (var mZone in moduleZones) {
          if (mZone.id == address!.zoneId) {
            return mZone.digitalPayment == true;
          }
        }
      }
    }

    // 2. Check selected address zoneData
    if (address?.zoneData != null && address!.zoneData!.isNotEmpty) {
      for (ZoneData zData in address.zoneData!) {
        if (targetZoneId != null && zData.id == targetZoneId) {
          return zData.digitalPayment == true;
        }
      }
    }

    // 3. Check local/sharedPref address zoneData
    final locAddress = AddressHelper.getUserAddressFromSharedPref();
    if (locAddress?.zoneData != null && locAddress!.zoneData!.isNotEmpty) {
      for (ZoneData zData in locAddress.zoneData!) {
        if (targetZoneId != null && zData.id == targetZoneId) {
          return zData.digitalPayment == true;
        }
      }
      if (address?.zoneId != null) {
        for (ZoneData zData in locAddress.zoneData!) {
          if (zData.id == address!.zoneId) {
            return zData.digitalPayment == true;
          }
        }
      }
    }

    if (address?.zoneData != null && address!.zoneData!.isNotEmpty) {
      return address.zoneData!.any((z) => z.digitalPayment == true);
    }
    if (locAddress?.zoneData != null && locAddress!.zoneData!.isNotEmpty) {
      return locAddress.zoneData!.any((z) => z.digitalPayment == true);
    }

    return configDigital;
  }

  num _calculatePrice({
    required Store? store,
    required List<CartModel?>? cartList,
  }) {
    num price = 0;
    if (cartList != null) {
      for (var cartModel in cartList) {
        if (Get.find<SplashController>()
            .getModuleConfig(cartModel!.item!.moduleType)
            .newVariation!) {
          price = price + (cartModel.item!.price! * cartModel.quantity!);
        } else {
          price = _calculateVariationPrice(store: store, cartList: cartList);
        }
      }
    }
    return PriceConverter.toFixed(price);
  }

  num _calculateAddonsPrice({
    required Store? store,
    required List<CartModel?>? cartList,
  }) {
    num addOns = 0;
    if (store != null && cartList != null) {
      for (var cartModel in cartList) {
        List<AddOns> addOnList = [];
        for (var addOnId in cartModel!.addOnIds!) {
          for (AddOns addOns in cartModel.item!.addOns!) {
            if (addOns.id == addOnId.id) {
              addOnList.add(addOns);
              break;
            }
          }
        }
        for (int index = 0; index < addOnList.length; index++) {
          addOns =
              addOns +
              (addOnList[index].price! * cartModel.addOnIds![index].quantity!);
        }
      }
    }
    return PriceConverter.toFixed(addOns);
  }

  num _calculateVariationPrice({
    required Store? store,
    required List<CartModel?>? cartList,
    bool calculateDiscount = false,
    bool calculateWithoutDiscount = false,
  }) {
    num variationPrice = 0;
    num variationDiscount = 0;
    if (store != null && cartList != null) {
      for (var cartModel in cartList) {
        num? discount = cartModel!.item!.storeDiscount == 0
            ? cartModel.item!.discount
            : cartModel.item!.storeDiscount;
        String? discountType = cartModel.item!.storeDiscount == 0
            ? cartModel.item!.discountType
            : 'percent';

        if (Get.find<SplashController>()
            .getModuleConfig(cartModel.item!.moduleType)
            .newVariation!) {
          isPassedVariationPrice = true;
          for (
            int index = 0;
            index < cartModel.item!.foodVariations!.length;
            index++
          ) {
            for (
              int i = 0;
              i <
                  cartModel
                      .item!
                      .foodVariations![index]
                      .variationValues!
                      .length;
              i++
            ) {
              if (cartModel.foodVariations![index][i]!) {
                variationPrice +=
                    PriceConverter.convertWithDiscount(
                      cartModel
                          .item!
                          .foodVariations![index]
                          .variationValues![i]
                          .optionPrice,
                      discount,
                      discountType,
                      isFoodVariation: true,
                    )! *
                    cartModel.quantity!;
                variationDiscount +=
                    cartModel
                        .item!
                        .foodVariations![index]
                        .variationValues![i]
                        .optionPrice! *
                    cartModel.quantity!;
              }
            }
          }
        } else {
          String variationType = '';
          for (int i = 0; i < cartModel.variation!.length; i++) {
            variationType = cartModel.variation![i].type!;
          }

          if (cartModel.item!.variations!.isNotEmpty) {
            for (Variation variation in cartModel.item!.variations!) {
              if (variation.type == variationType) {
                variationPrice += variation.price! * cartModel.quantity!;
                break;
              }
            }
          } else {
            variationDiscount +=
                PriceConverter.convertWithDiscount(
                  cartModel.item!.price,
                  discount,
                  discountType,
                )! *
                cartModel.quantity!;
            variationPrice += cartModel.item!.price! * cartModel.quantity!;
          }
        }
      }
    }
    if (calculateDiscount) {
      return variationDiscount - variationPrice;
    } else if (calculateWithoutDiscount) {
      return variationDiscount;
    } else {
      return variationPrice;
    }
  }

  num _calculateDiscount({
    required Store? store,
    required List<CartModel?>? cartList,
    required num price,
    required num addOns,
  }) {
    num discount = 0;
    if (store != null && cartList != null) {
      for (var cartModel in cartList) {
        num? dis =
            (store.discount != null &&
                    DateConverter.isAvailable(
                      store.discount!.startTime,
                      store.discount!.endTime,
                    )) &&
                cartModel!.item!.flashSale != 1
            ? store.discount!.discount
            : cartModel!.item!.discount;
        String? disType =
            (store.discount != null &&
                    DateConverter.isAvailable(
                      store.discount!.startTime,
                      store.discount!.endTime,
                    )) &&
                cartModel.item!.flashSale != 1
            ? 'percent'
            : cartModel.item!.discountType;
        if (Get.find<SplashController>()
            .getModuleConfig(cartModel.item!.moduleType)
            .newVariation!) {
          num d =
              (cartModel.item!.price! -
                  PriceConverter.convertWithDiscount(
                    cartModel.item!.price,
                    dis,
                    disType,
                  )!) *
              cartModel.quantity!;
          discount = discount + d;
          if (disType == 'percent' && discount != 0) {
            discount =
                discount +
                _calculateFoodVariationDiscount(cartModel: cartModel);
          }
        } else {
          String variationType = '';
          num variationPrice = 0;
          num variationWithoutDiscountPrice = 0;
          for (int i = 0; i < cartModel.variation!.length; i++) {
            variationType = cartModel.variation![i].type!;
          }
          if (cartModel.item!.variations!.isNotEmpty) {
            for (Variation variation in cartModel.item!.variations!) {
              if (variation.type == variationType) {
                variationPrice +=
                    PriceConverter.convertWithDiscount(
                      variation.price,
                      dis,
                      disType,
                    )! *
                    cartModel.quantity!;
                variationWithoutDiscountPrice +=
                    variation.price! * cartModel.quantity!;
                break;
              }
            }
            discount =
                discount + (variationWithoutDiscountPrice - variationPrice);
          } else {
            num d =
                (cartModel.item!.price! -
                    PriceConverter.convertWithDiscount(
                      cartModel.item!.price,
                      dis,
                      disType,
                    )!) *
                cartModel.quantity!;
            discount = discount + d;
          }
        }
      }
    }

    if (store != null && store.discount != null) {
      if (store.discount!.maxDiscount != 0 &&
          store.discount!.maxDiscount! < discount) {
        discount = store.discount!.maxDiscount!;
      }
      if (store.discount!.minPurchase != 0 &&
          store.discount!.minPurchase! > (price + addOns)) {
        discount = 0;
      }
    }
    return PriceConverter.toFixed(discount);
  }

  num _calculateFoodVariationDiscount({required CartModel? cartModel}) {
    num variationPrice = 0;
    num variationDiscount = 0;
    if (cartModel != null) {
      num? discount = cartModel.item!.storeDiscount == 0
          ? cartModel.item!.discount
          : cartModel.item!.storeDiscount;
      String? discountType = cartModel.item!.storeDiscount == 0
          ? cartModel.item!.discountType
          : 'percent';
      for (
        int index = 0;
        index < cartModel.item!.foodVariations!.length;
        index++
      ) {
        for (
          int i = 0;
          i < cartModel.item!.foodVariations![index].variationValues!.length;
          i++
        ) {
          if (cartModel.foodVariations![index][i]!) {
            variationPrice +=
                PriceConverter.convertWithDiscount(
                  cartModel
                      .item!
                      .foodVariations![index]
                      .variationValues![i]
                      .optionPrice,
                  discount,
                  discountType,
                  isFoodVariation: true,
                )! *
                cartModel.quantity!;
            variationDiscount +=
                cartModel
                    .item!
                    .foodVariations![index]
                    .variationValues![i]
                    .optionPrice! *
                cartModel.quantity!;
          }
        }
      }
    }
    return variationDiscount - variationPrice;
  }

  num _calculateOrderAmount({
    required num price,
    required num variations,
    required num discount,
    required num addOns,
    required num couponDiscount,
    required List<CartModel?>? cartList,
    required num referralDiscount,
  }) {
    num orderAmount = 0;
    num variationPrice = 0;
    if (cartList != null &&
        cartList.isNotEmpty &&
        Get.find<SplashController>()
            .getModuleConfig(cartList[0]?.item?.moduleType)
            .newVariation!) {
      variationPrice = variations;
    }
    orderAmount =
        (price + variationPrice - discount) +
        addOns -
        couponDiscount -
        referralDiscount;
    return PriceConverter.toFixed(orderAmount);
  }

  num _calculateTax({
    required bool taxIncluded,
    required num orderAmount,
    required num? taxPercent,
  }) {
    num tax = 0;
    if (taxPercent != null && taxPercent > 0) {
      if (taxIncluded) {
        tax = orderAmount * taxPercent / (100 + taxPercent);
      } else {
        tax = PriceConverter.calculation(orderAmount, taxPercent, 'percent', 1);
      }
    }
    num finalTax = PriceConverter.toFixed(tax);
    debugPrint('=== [CHECKOUT TAX CALCULATION] ===');
    debugPrint('Order Amount: $orderAmount');
    debugPrint('Tax Percent: $taxPercent%');
    debugPrint('Tax Included: $taxIncluded');
    debugPrint('Calculated Tax: $finalTax');
    debugPrint('==================================');
    return finalTax;
  }

  num _calculateSubTotal({
    required num price,
    required num addOns,
    required num variations,
    required List<CartModel?>? cartList,
  }) {
    num subTotal = 0;
    bool isFoodVariation = false;

    if (cartList != null && cartList.isNotEmpty) {
      isFoodVariation = Get.find<SplashController>()
          .getModuleConfig(cartList[0]!.item!.moduleType)
          .newVariation!;
    }
    if (isFoodVariation) {
      subTotal = price + addOns + variations;
    } else {
      subTotal = price;
    }

    return subTotal;
  }

  num _calculateOriginalDeliveryCharge({
    required Store? store,
    required AddressModel? address,
    required num? distance,
    required num? extraCharge,
  }) {
    num deliveryCharge = -1;
    if (store == null) return deliveryCharge;

    Pivot? moduleData;
    ZoneData? zoneData;
    List<ZoneData>? zoneDataList = address?.zoneData;
    if (zoneDataList == null || zoneDataList.isEmpty) {
      zoneDataList = AddressHelper.getUserAddressFromSharedPref()?.zoneData;
    }
    if (zoneDataList != null) {
      for (ZoneData zData in zoneDataList) {
        if (zData.modules != null) {
          for (Modules m in zData.modules!) {
            if ((m.id == store.moduleId ||
                    (store.moduleId == null &&
                        m.id == Get.find<SplashController>().module?.id)) &&
                (m.pivot?.zoneId == store.zoneId || zData.id == store.zoneId)) {
              moduleData = m.pivot;
              break;
            }
          }
        }

        if (zData.id == store.zoneId) {
          zoneData = zData;
        }
      }
    }
    num perKmCharge = 0;
    num minimumCharge = 0;
    num? maximumCharge;
    if (distance != null &&
        distance != -1 &&
        store.selfDeliverySystem == 1 &&
        store.deliveryCharges == true) {
      perKmCharge = store.perKmShippingCharge ?? 0;
      minimumCharge = store.minimumShippingCharge ?? 0;
      maximumCharge = store.maximumShippingCharge;
    } else {
      if (distance != null && distance != -1) {
        final configModel = Get.find<SplashController>().configModel;
        if (configModel?.deliveryChargeDistance != null &&
            configModel?.deliveryChargeAmount != null &&
            distance <= configModel!.deliveryChargeDistance!) {
          deliveryCharge = configModel.deliveryChargeAmount!;
          if (store.selfDeliverySystem == 0 && extraCharge != null) {
            extraChargeForToolTip = extraCharge;
            deliveryCharge = deliveryCharge + extraCharge;
          }
          return PriceConverter.toFixed(deliveryCharge);
        }
      }
      if (distance != null && distance != -1 && moduleData != null) {
        perKmCharge = moduleData.perKmShippingCharge ?? 0;
        minimumCharge = moduleData.minimumShippingCharge ?? 0;
        maximumCharge = moduleData.maximumShippingCharge;
      }
    }

    if (maximumCharge == null || maximumCharge == 0) {
      if (store.maximumShippingCharge != null &&
          store.maximumShippingCharge! > 0) {
        maximumCharge = store.maximumShippingCharge;
      }
    }

    if (perKmCharge == 0 && minimumCharge == 0) {
      final config = Get.find<SplashController>().configModel;
      perKmCharge = config?.perKmShippingCharge ?? 0;
      minimumCharge = config?.minimumShippingCharge ?? 0;
    }
    if (distance != null && distance != -1) {
      deliveryCharge = distance * perKmCharge;
      if (deliveryCharge < minimumCharge) {
        deliveryCharge = minimumCharge;
      } else if (maximumCharge != null &&
          maximumCharge > 0 &&
          deliveryCharge > maximumCharge) {
        deliveryCharge = maximumCharge;
      }
    }

    if (store.selfDeliverySystem == 0 && extraCharge != null) {
      extraChargeForToolTip = extraCharge;
      deliveryCharge = deliveryCharge + extraCharge;
    }

    if (store.selfDeliverySystem == 0 &&
        zoneData != null &&
        zoneData.increaseDeliveryFeeStatus == 1 &&
        deliveryCharge > 0) {
      badWeatherChargeForToolTip =
          deliveryCharge * ((zoneData.increaseDeliveryFee ?? 0) / 100);
      deliveryCharge =
          deliveryCharge +
          (deliveryCharge * ((zoneData.increaseDeliveryFee ?? 0) / 100));
    }

    return PriceConverter.toFixed(deliveryCharge);
  }

  num _calculateDeliveryCharge({
    required Store? store,
    required AddressModel? address,
    required num? distance,
    required num? extraCharge,
    required String orderType,
    required num orderAmount,
  }) {
    num deliveryCharge = _calculateOriginalDeliveryCharge(
      store: store,
      address: address,
      distance: distance,
      extraCharge: extraCharge,
    )..print;

    ConfigModel? configModel = Get.find<SplashController>().configModel;
    bool isStoreCustomDelivery =
        (store != null &&
        store.selfDeliverySystem == 1 &&
        store.deliveryCharges == true);

    if (orderType == 'take_away' ||
        (store != null && store.freeDelivery == true) ||
        /// below condition is to give free delivery for all
        (!isStoreCustomDelivery &&
            configModel?.adminFreeDelivery?.status == true &&
            (configModel?.adminFreeDelivery?.type != null &&
                configModel?.adminFreeDelivery?.type ==
                    'free_delivery_to_all_store')) ||
        /// below condition is to give free delivery for
        /// below order amount
        (!isStoreCustomDelivery &&
            configModel?.adminFreeDelivery?.status == true &&
            (configModel?.adminFreeDelivery?.type != null &&
                configModel?.adminFreeDelivery?.type ==
                    'free_delivery_by_order_amount') &&
            (configModel!.adminFreeDelivery?.freeDeliveryOver != null &&
                orderAmount >=
                    configModel.adminFreeDelivery!.freeDeliveryOver!)) ||
        /// below condition is to give free delivery for
        /// min km
        (!isStoreCustomDelivery &&
            configModel?.adminFreeDelivery?.status == true &&
            (configModel?.adminFreeDelivery?.type != null &&
                configModel?.adminFreeDelivery?.type ==
                    'free_delivery_by_min_km') &&
            (configModel!.adminFreeDelivery?.freeDeliveryKm != null &&
                (configModel.adminFreeDelivery?.freeDeliveryKm ?? 0) >=
                    (distance ?? 0))) ||
        /// below condition is to give free delivery for
        /// store wise
        (!isStoreCustomDelivery &&
            configModel?.adminFreeDelivery?.status == true &&
            (configModel?.adminFreeDelivery?.type != null &&
                configModel?.adminFreeDelivery?.type ==
                    'free_delivery_by_store') &&
            (configModel!.adminFreeDelivery?.storeIds != null &&
                configModel.adminFreeDelivery!.storeIds!.contains(
                  store?.id,
                ))) ||
        Get.find<CouponController>().freeDelivery ||
        (AuthHelper.isGuestLoggedIn() &&
            (Get.find<CheckoutController>().guestAddress == null &&
                Get.find<CheckoutController>().orderType != 'take_away'))) {
      deliveryCharge = 0;
    }

    return PriceConverter.toFixed(deliveryCharge);
  }

  num _calculateTotal({
    required num subTotal,
    required num deliveryCharge,
    required num discount,
    required num couponDiscount,
    required bool taxIncluded,
    required num tax,
    required String orderType,
    required num tips,
    required num additionalCharge,
    required num extraPackagingCharge,
  }) {
    return PriceConverter.toFixed(
      subTotal +
          (deliveryCharge == -1 ? 0 : deliveryCharge) -
          discount -
          couponDiscount +
          (taxIncluded ? 0 : tax) +
          ((orderType != 'take_away' &&
                  Get.find<SplashController>().configModel!.dmTipsStatus == 1)
              ? tips
              : 0) +
          additionalCharge +
          extraPackagingCharge,
    );
  }

  bool _checkZoneOfflinePaymentOnOff({
    required AddressModel? addressModel,
    required CheckoutController checkoutController,
  }) {
    bool? status = false;
    ZoneData? zoneData;
    for (var data in addressModel?.zoneData ?? []) {
      if (data.id == checkoutController.store?.zoneId) {
        zoneData = data;
        break;
      }
    }
    status = zoneData?.offlinePayment ?? false;
    return status;
  }

  bool _checkPrescriptionRequired() {
    if (widget.storeId == null &&
        Get.find<SplashController>()
            .configModel!
            .moduleConfig!
            .module!
            .orderAttachment!) {
      for (var cart in _cartList!) {
        if (cart!.item!.isPrescriptionRequired!) {
          return true;
        }
      }
    }
    return false;
  }

  num _calculateExtraPackagingCharge(CheckoutController checkoutController) {
    if ((checkoutController.store?.extraPackagingStatus ?? true) &&
        (Get.find<CartController>().needExtraPackage)) {
      return checkoutController.store?.extraPackagingAmount ?? 0;
    }
    return 0;
  }

  num _calculateReferralDiscount(
    num subTotal,
    num discount,
    num couponDiscount,
  ) {
    num referralDiscount = 0;
    if (Get.find<ProfileController>().userInfoModel != null &&
        Get.find<ProfileController>().userInfoModel!.isValidForDiscount!) {
      if (Get.find<ProfileController>().userInfoModel!.discountAmountType! ==
          "percentage") {
        referralDiscount =
            (Get.find<ProfileController>().userInfoModel!.discountAmount! /
                100) *
            (subTotal - discount - couponDiscount);
      } else {
        referralDiscount =
            Get.find<ProfileController>().userInfoModel!.discountAmount!;
      }
    }
    return PriceConverter.toFixed(referralDiscount);
  }

  Future<void> showCashBackSnackBar() async {
    await Get.find<HomeController>().getCashBackData(_payableAmount!);
    num? cashBackAmount =
        Get.find<HomeController>().cashBackData?.cashbackAmount ?? 0;
    String? cashBackType =
        Get.find<HomeController>().cashBackData?.cashbackType ?? '';
    String text =
        '${'you_will_get'.tr} ${cashBackType == 'amount' ? PriceConverter.convertPrice(cashBackAmount) : '${cashBackAmount.toStringAsFixed(0)}%'} ${'cash_back_after_completing_order'.tr}';
    if (cashBackAmount > 0) {
      showCustomSnackBar(text, isError: false);
    }
  }

  List<_AvailablePaymentOption> _getAvailablePaymentOptions(num totalPrice) {
    List<_AvailablePaymentOption> options = [];
    final configModel = Get.find<SplashController>().configModel;
    final checkoutController = Get.find<CheckoutController>();
    bool isLoggedIn = AuthHelper.isLoggedIn();

    bool notHideCod = true;
    bool notHideDigital = true;
    bool notHideWallet = true;

    if (!AuthHelper.isGuestLoggedIn() && checkoutController.isPartialPay) {
      notHideWallet = false;
      if (configModel?.partialPaymentMethod == 'cod') {
        notHideCod = true;
        notHideDigital = false;
      } else if (configModel?.partialPaymentMethod == 'digital_payment') {
        notHideCod = false;
        notHideDigital = true;
      } else if (configModel?.partialPaymentMethod == 'both') {
        notHideCod = true;
        notHideDigital = true;
      }
    }

    // 1. Cash on Delivery (index 0)
    if ((_isCashOnDeliveryActive ?? false) && notHideCod) {
      options.add(_AvailablePaymentOption(index: 0));
    }

    // 2. Wallet (index 1)
    if (_isWalletActive && notHideWallet && isLoggedIn) {
      num walletBalance =
          Get.find<ProfileController>().userInfoModel?.walletBalance ?? 0;
      if (walletBalance >= totalPrice && !checkoutController.isPartialPay) {
        options.add(_AvailablePaymentOption(index: 1));
      }
    }

    // 3. Digital Payment (index 2)
    if ((_isDigitalPaymentActive ?? false) && notHideDigital) {
      final activeGateways = configModel?.activePaymentMethodList;
      if (activeGateways != null && activeGateways.isNotEmpty) {
        for (var gateway in activeGateways) {
          if (gateway.getWay != null && gateway.getWay!.isNotEmpty) {
            options.add(
              _AvailablePaymentOption(
                index: 2,
                digitalPaymentName: gateway.getWay,
              ),
            );
          }
        }
      } else {
        options.add(_AvailablePaymentOption(index: 2));
      }
    }

    // 4. Offline Payment (index 3)
    if (_isOfflinePaymentActive &&
        checkoutController.offlineMethodList != null &&
        checkoutController.offlineMethodList!.isNotEmpty) {
      for (int i = 0; i < checkoutController.offlineMethodList!.length; i++) {
        options.add(_AvailablePaymentOption(index: 3, offlineMethodIndex: i));
      }
    }

    return options;
  }

  void _autoSelectPaymentOption(_AvailablePaymentOption option) {
    final checkoutController = Get.find<CheckoutController>();
    checkoutController.setPaymentMethod(option.index, isUpdate: true);
    if (option.index == 2 && option.digitalPaymentName != null) {
      checkoutController.changeDigitalPaymentName(
        option.digitalPaymentName!,
        willUpdate: true,
      );
    } else if (option.index == 3 && option.offlineMethodIndex != null) {
      checkoutController.selectOfflineBank(
        option.offlineMethodIndex!,
        canUpdate: true,
      );
    }
  }
}

class _AvailablePaymentOption {
  final int index;
  final String? digitalPaymentName;
  final int? offlineMethodIndex;

  _AvailablePaymentOption({
    required this.index,
    this.digitalPaymentName,
    this.offlineMethodIndex,
  });
}

import 'package:expandable_bottom_sheet/expandable_bottom_sheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:friday_sa/features/address/domain/models/address_model.dart';
import 'package:friday_sa/features/cart/controllers/cart_controller.dart';
import 'package:friday_sa/features/cart/widgets/extra_packaging_widget.dart';
import 'package:friday_sa/features/cart/widgets/not_available_bottom_sheet_widget.dart';
import 'package:friday_sa/features/checkout/controllers/checkout_controller.dart';
import 'package:friday_sa/features/coupon/controllers/coupon_controller.dart';
import 'package:friday_sa/common/enums/data_source_enum.dart';
import 'package:friday_sa/features/location/controllers/location_controller.dart';
import 'package:friday_sa/features/location/domain/models/zone_response_model.dart';
import 'package:friday_sa/features/profile/controllers/profile_controller.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/store/controllers/store_controller.dart';
import 'package:friday_sa/features/cart/domain/models/cart_model.dart';
import 'package:friday_sa/features/item/domain/models/item_model.dart';
import 'package:friday_sa/features/store/domain/models/store_model.dart';
import 'package:friday_sa/helper/address_helper.dart';
import 'package:friday_sa/helper/module_helper.dart';
import 'package:friday_sa/helper/price_converter.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/helper/string_extension.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/images.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/custom_app_bar.dart';
import 'package:friday_sa/common/widgets/custom_button.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';
import 'package:friday_sa/common/widgets/footer_view.dart';
import 'package:friday_sa/common/widgets/item_widget.dart';
import 'package:friday_sa/common/widgets/menu_drawer.dart';
import 'package:friday_sa/common/widgets/no_data_screen.dart';
import 'package:friday_sa/common/widgets/web_constrained_box.dart';
import 'package:friday_sa/common/widgets/web_page_title_widget.dart';
import 'package:friday_sa/features/cart/widgets/cart_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/features/cart/widgets/web_cart_items_widget.dart';
import 'package:friday_sa/features/cart/widgets/web_suggested_item_view_widget.dart';
import 'package:friday_sa/features/home/screens/home_screen.dart';
import 'package:friday_sa/features/store/screens/store_screen.dart';
import 'package:friday_sa/helper/free_delivery_helper.dart';
import 'package:friday_sa/features/location/controllers/location_controller.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:friday_sa/common/widgets/custom_dropdown.dart';
import 'package:friday_sa/common/widgets/address_widget.dart';
import 'package:geolocator/geolocator.dart';
import 'package:friday_sa/features/address/controllers/address_controller.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key, required this.fromNav});
  final bool fromNav;

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final ScrollController scrollController = ScrollController();
  GlobalKey<ExpandableBottomSheetState> key = GlobalKey();

  final GlobalKey _widgetKey = GlobalKey();
  double _height = 0;
  double? _lastExpandableContentHeight;
  bool _isHeightCheckScheduled = false;
  Position? _currentGpsPosition;
  bool _isFirstLoad = true;

  @override
  void initState() {
    super.initState();

    final checkout = Get.find<CheckoutController>();
    checkout.setAddressLoading(true, notify: false);
    _isFirstLoad = true;
    Get.find<CartController>().setExpanded(false, canUpdate: false);
    initCall();
    _initLiveGpsLocation();
  }

  Future<void> _initLiveGpsLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.always ||
          permission == LocationPermission.whileInUse) {
        Position? lastKnown = await Geolocator.getLastKnownPosition();
        if (lastKnown != null && mounted) {
          setState(() {
            _currentGpsPosition = lastKnown;
          });
          _calculateDistanceIfPossible();
        }
        Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.medium,
          ),
        ).timeout(const Duration(seconds: 2)).then((pos) {
          if (mounted) {
            setState(() {
              _currentGpsPosition = pos;
            });
            _calculateDistanceIfPossible();
          }
        }).catchError((_) {});
      }
    } catch (_) {}
  }

  Future<void> initCall() async {
    _initialBottomSheetShowHide();
    // Refresh latest admin config (e.g. free delivery changes reflect immediately)
    // fromCountry:true prevents route() from being called and redirecting to Home
    Get.find<SplashController>().getConfigData(fromCountry: true);
    if (Get.find<CartController>().cartList.isEmpty) {
      await Get.find<CartController>().getCartDataOnline();
    }
    if (Get.find<CartController>().cartList.isNotEmpty) {
      if (Get.find<CartController>().addCutlery) {
        Get.find<CartController>().updateCutlery(willUpdate: false);
      }
      if (Get.find<CartController>().needExtraPackage) {
        Get.find<CartController>().toggleExtraPackage(willUpdate: false);
      }
      Get.find<CartController>().setAvailableIndex(-1, willUpdate: false);
      Get.find<StoreController>().getCartStoreSuggestedItemList(
        Get.find<CartController>().cartList[0].item?.storeId,
      );
      Get.find<StoreController>()
          .getStoreDetails(
            Store(
              id: Get.find<CartController>().cartList[0].item?.storeId,
              name: null,
            ),
            false,
            fromCart: true,
          )
          .then((_) {
            _calculateDistanceIfPossible();
          });
      Get.find<CartController>().calculationCart();
      showReferAndEarnSnackBar();
    }
  }

  Future<void> _calculateDistanceIfPossible() async {
    try {
      final checkoutController = Get.find<CheckoutController>();
      final store =
          Get.find<StoreController>().cartStore ??
          Get.find<StoreController>().store;
      final addressController = Get.find<AddressController>();
      final addressList = _getAddressList(
        addressList: addressController.addressList,
        store: store,
        currentPosition: _currentGpsPosition,
      );

      if (_isFirstLoad && addressList.isNotEmpty) {
        _isFirstLoad = false;
        checkoutController.setAddressIndex(0, isUpdate: false);
      }

      final userAddress = _resolveSelectedAddress(
        addressList: addressList,
        checkoutController: checkoutController,
        store: store,
      );

      if (userAddress?.latitude != null &&
          userAddress?.longitude != null &&
          store?.latitude != null &&
          store?.longitude != null) {
        checkoutController.setAddressLoading(true);
        if (userAddress!.zoneData == null || userAddress.zoneData!.isEmpty) {
          var zoneResp = await Get.find<LocationController>().getZone(
            userAddress.latitude,
            userAddress.longitude,
            false,
          );
          if (zoneResp.isSuccess) {
            userAddress.zoneData = zoneResp.zoneData;
          }
        }
        await checkoutController.getDistanceInKM(
          LatLng(
            double.parse(userAddress.latitude!),
            double.parse(userAddress.longitude!),
          ),
          LatLng(
            double.parse(store!.latitude!),
            double.parse(store.longitude!),
          ),
        );
        checkoutController.setAddressLoading(false);
        checkoutController.update();
        if (mounted) {
          setState(() {});
        }
      }
    } catch (e) {
      Get.find<CheckoutController>().setAddressLoading(false);
      debugPrint("Error calculating distance in cart: $e");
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
                    borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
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
                    borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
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
      );
    }
    return dropDownAddressList;
  }

  Widget _addressView(BuildContext context) {
    return GetBuilder<AddressController>(
      builder: (addressController) {
        return GetBuilder<LocationController>(
          builder: (locationController) {
            return GetBuilder<CheckoutController>(
              builder: (checkoutController) {
                final store =
                    Get.find<StoreController>().cartStore ??
                    Get.find<StoreController>().store;
                final address = _getAddressList(
                  addressList: addressController.addressList,
                  store: store,
                  currentPosition: _currentGpsPosition,
                );
                final addressDropdownList = _getDropdownAddressList(
                  context: context,
                  address: address,
                  store: store,
                );

                _resolveSelectedAddress(
                  addressList: address,
                  checkoutController: checkoutController,
                  store: store,
                );
                int selectedIndex =
                    (checkoutController.addressIndex != null &&
                        checkoutController.addressIndex! >= 0 &&
                        checkoutController.addressIndex! < address.length)
                    ? checkoutController.addressIndex!
                    : 0;

                return Container(
                  margin: const EdgeInsets.only(
                    bottom: Dimensions.paddingSizeSmall,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(
                      ResponsiveHelper.isDesktop(context)
                          ? Dimensions.radiusDefault
                          : Dimensions.radiusSmall,
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: Dimensions.paddingSizeDefault,
                    vertical: Dimensions.paddingSizeSmall,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.location_on_outlined,
                                size: 18,
                                color: Theme.of(context).primaryColor,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'deliver_to'.tr,
                                style: robotoBold.copyWith(
                                  fontSize: Dimensions.fontSizeDefault,
                                ),
                              ),
                            ],
                          ),
                          TextButton.icon(
                            onPressed: () async {
                              var newAddress = await Get.toNamed(
                                RouteHelper.getAddAddressRoute(
                                  true,
                                  false,
                                  store?.zoneId,
                                ),
                              );
                              if (newAddress != null) {
                                if (newAddress.zoneData == null ||
                                    newAddress.zoneData!.isEmpty) {
                                  var zoneResp =
                                      await Get.find<LocationController>()
                                          .getZone(
                                            newAddress.latitude,
                                            newAddress.longitude,
                                            false,
                                          );
                                  if (zoneResp.isSuccess) {
                                    newAddress.zoneData = zoneResp.zoneData;
                                  }
                                }
                                await Get.find<AddressController>()
                                    .getAddressList();
                                _calculateDistanceIfPossible();
                              }
                            },
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            icon: Icon(
                              Icons.add,
                              size: 16,
                              color: Theme.of(context).primaryColor,
                            ),
                            label: Text(
                              'add_new'.tr,
                              style: robotoMedium.copyWith(
                                fontSize: Dimensions.fontSizeSmall,
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: Dimensions.paddingSizeExtraSmall),
                      address.isEmpty
                          ? Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(
                                Dimensions.paddingSizeDefault,
                              ),
                              decoration: BoxDecoration(
                                color: Theme.of(
                                  context,
                                ).colorScheme.error.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(
                                  Dimensions.radiusDefault,
                                ),
                                border: Border.all(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.error.withValues(alpha: 0.3),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.warning_amber_rounded,
                                    color: Theme.of(context).colorScheme.error,
                                  ),
                                  const SizedBox(
                                    width: Dimensions.paddingSizeSmall,
                                  ),
                                  Expanded(
                                    child: Text(
                                      'please_setup_your_delivery_address_first'
                                          .tr,
                                      style: robotoMedium.copyWith(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.error,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : Container(
                              constraints: BoxConstraints(
                                minHeight: ResponsiveHelper.isDesktop(context)
                                    ? 85
                                    : 65,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  Dimensions.radiusDefault,
                                ),
                                color: Theme.of(context).cardColor,
                                border: Border.all(
                                  color: Theme.of(
                                    context,
                                  ).primaryColor.withValues(alpha: 0.2),
                                  width: 1,
                                ),
                              ),
                              child: CustomDropdown<int>(
                                key: ValueKey(
                                  'cart_addr_${selectedIndex}_${address[selectedIndex].id ?? address[selectedIndex].address}',
                                ),
                                onChange: (int? value, int index) async {
                                  checkoutController.setAddressIndex(index);
                                  checkoutController.setAddressLoading(true);
                                  AddressModel selectedAddress = address[index];

                                  double? originLat = double.tryParse(
                                    selectedAddress.latitude ?? '',
                                  );
                                  double? originLng = double.tryParse(
                                    selectedAddress.longitude ?? '',
                                  );
                                  double? destLat = double.tryParse(
                                    store?.latitude ?? '',
                                  );
                                  double? destLng = double.tryParse(
                                    store?.longitude ?? '',
                                  );

                                  if (selectedAddress.zoneData == null ||
                                      selectedAddress.zoneData!.isEmpty) {
                                    var zoneResp =
                                        await Get.find<LocationController>()
                                            .getZone(
                                              selectedAddress.latitude,
                                              selectedAddress.longitude,
                                              false,
                                            );
                                    if (zoneResp.isSuccess) {
                                      selectedAddress.zoneData =
                                          zoneResp.zoneData;
                                    }
                                  }

                                  if (originLat != null &&
                                      originLng != null &&
                                      destLat != null &&
                                      destLng != null) {
                                    await checkoutController.getDistanceInKM(
                                      LatLng(originLat, originLng),
                                      LatLng(destLat, destLng),
                                    );
                                  }
                                  checkoutController.setAddressLoading(false);
                                  checkoutController.update();
                                  Get.find<CartController>().update();
                                  Get.find<StoreController>().update();
                                  if (mounted) {
                                    setState(() {});
                                  }
                                },
                                dropdownButtonStyle: DropdownButtonStyle(
                                  height: 45,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: Dimensions.paddingSizeExtraSmall,
                                    horizontal:
                                        Dimensions.paddingSizeExtraSmall,
                                  ),
                                  primaryColor: Theme.of(
                                    context,
                                  ).textTheme.bodyLarge!.color,
                                ),
                                dropdownStyle: DropdownStyle(
                                  elevation: 10,
                                  borderRadius: BorderRadius.circular(
                                    Dimensions.radiusDefault,
                                  ),
                                  padding: const EdgeInsets.all(
                                    Dimensions.paddingSizeExtraSmall,
                                  ),
                                ),
                                items: addressDropdownList,
                                child: AddressWidget(
                                  address: address[selectedIndex],
                                  fromAddress: false,
                                  fromCheckout: true,
                                ),
                              ),
                            ),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  void _initialBottomSheetShowHide() {
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (!mounted) return;
      Get.find<CartController>().setExpanded(true);
      key.currentState?.expand();
      Future.delayed(const Duration(seconds: 3), () {
        if (!mounted) return;
        Get.find<CartController>().setExpanded(false);
        setState(() {
          key.currentState?.contract();
        });
      });
    });
  }

  void _checkAndAdjustBottomSheetHeight() {
    if (_isHeightCheckScheduled) return;
    _isHeightCheckScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _isHeightCheckScheduled = false;
      if (!mounted) return;
      final RenderBox? renderBox =
          _widgetKey.currentContext?.findRenderObject() as RenderBox?;
      if (renderBox != null && renderBox.hasSize) {
        final currentHeight = renderBox.size.height;
        if (_lastExpandableContentHeight != currentHeight) {
          _lastExpandableContentHeight = currentHeight;
          final cartController = Get.find<CartController>();
          final isExpanded =
              cartController.isExpanded ||
              (key.currentState?.expansionStatus == ExpansionStatus.expanded);
          if (isExpanded) {
            _height = currentHeight;
            key.currentState?.expand();
          }
        }
      }
    });
  }

  void _getExpandedBottomSheetHeight() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final RenderBox? renderBox =
          _widgetKey.currentContext?.findRenderObject() as RenderBox?;
      if (renderBox != null && renderBox.hasSize) {
        final size = renderBox.size;
        if (!mounted) return;
        setState(() {
          _height = size.height;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isDesktop = ResponsiveHelper.isDesktop(context);
    if (!isDesktop) {
      _checkAndAdjustBottomSheetHeight();
    }

    return Scaffold(
      appBar: CustomAppBar(
        title: 'my_cart'.tr,
        backButton: ResponsiveHelper.isDesktop(context) || !widget.fromNav,
      ),
      endDrawer: const MenuDrawer(),
      endDrawerEnableOpenDragGesture: false,
      body: GetBuilder<StoreController>(
        builder: (storeController) {
          final splashController = Get.find<SplashController>();
          return GetBuilder<CartController>(
            builder: (cartController) {
              return cartController.cartList.isNotEmpty
                  ? Column(
                      children: [
                        Expanded(
                          child: ExpandableBottomSheet(
                            key: key,
                            persistentHeader: isDesktop
                                ? const SizedBox()
                                : InkWell(
                                    onTap: () {
                                      if (cartController.isExpanded) {
                                        cartController.setExpanded(false);
                                        setState(() {
                                          key.currentState?.contract();
                                        });
                                      } else {
                                        cartController.setExpanded(true);
                                        setState(() {
                                          key.currentState?.expand();
                                        });
                                      }
                                    },
                                    child: Container(
                                      color: Theme.of(context).cardColor,
                                      child: Container(
                                        constraints:
                                            const BoxConstraints.expand(
                                              height: 30,
                                            ),
                                        decoration: BoxDecoration(
                                          color: Theme.of(context).disabledColor
                                              .withValues(alpha: 0.5),
                                          borderRadius: const BorderRadius.only(
                                            topLeft: Radius.circular(
                                              Dimensions.radiusDefault,
                                            ),
                                            topRight: Radius.circular(
                                              Dimensions.radiusDefault,
                                            ),
                                          ),
                                        ),
                                        child: Icon(
                                          Icons.drag_handle,
                                          color: Theme.of(context).hintColor,
                                          size: 25,
                                        ),
                                      ),
                                    ),
                                  ),
                            background: Column(
                              children: [
                                WebScreenTitleWidget(title: 'cart_list'.tr),
                                Expanded(
                                  child: SingleChildScrollView(
                                    controller: scrollController,
                                    physics: const ClampingScrollPhysics(),
                                    padding: ResponsiveHelper.isDesktop(context)
                                        ? const EdgeInsets.only(
                                            top: Dimensions.paddingSizeSmall,
                                          )
                                        : EdgeInsets.zero,
                                    child: FooterView(
                                      child: SizedBox(
                                        width: Dimensions.webMaxWidth,
                                        child: Column(
                                          children: [
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                ResponsiveHelper.isDesktop(
                                                      context,
                                                    )
                                                    ? WebCardItemsWidget(
                                                        cartList: cartController
                                                            .cartList,
                                                      )
                                                    : Expanded(
                                                        flex: 7,
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            WebConstrainedBox(
                                                              dataLength:
                                                                  cartController
                                                                      .cartList
                                                                      .length,
                                                              minLength: 5,
                                                              minHeight: 0.6,
                                                              child: Column(
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  ListView.separated(
                                                                    physics:
                                                                        const NeverScrollableScrollPhysics(),
                                                                    shrinkWrap:
                                                                        true,
                                                                    itemCount: cartController
                                                                        .cartList
                                                                        .length,
                                                                    padding: const EdgeInsets.all(
                                                                      Dimensions
                                                                          .paddingSizeSmall,
                                                                    ),
                                                                    itemBuilder:
                                                                        (
                                                                          context,
                                                                          index,
                                                                        ) {
                                                                          return CartItemWidget(
                                                                            cart:
                                                                                cartController.cartList[index],
                                                                            cartIndex:
                                                                                index,
                                                                            addOns:
                                                                                cartController.addOnsList[index],
                                                                            isAvailable:
                                                                                cartController.availableList[index],
                                                                          );
                                                                        },
                                                                    separatorBuilder:
                                                                        (
                                                                          context,
                                                                          index,
                                                                        ) => Divider(
                                                                          color:
                                                                              Theme.of(
                                                                                context,
                                                                              ).disabledColor.withValues(
                                                                                alpha: 0.3,
                                                                              ),
                                                                          thickness:
                                                                              0.5,
                                                                          height:
                                                                              1,
                                                                        ),
                                                                  ),
                                                                  const Divider(
                                                                    thickness:
                                                                        0.5,
                                                                    height: 5,
                                                                  ),
                                                                  Padding(
                                                                    padding: const EdgeInsets.only(
                                                                      left: Dimensions
                                                                          .paddingSizeExtraSmall,
                                                                    ),
                                                                    child: TextButton.icon(
                                                                      onPressed: () {
                                                                        final storeId = cartController
                                                                            .cartList[0]
                                                                            .item
                                                                            ?.storeId;
                                                                        final moduleId = cartController
                                                                            .cartList[0]
                                                                            .item
                                                                            ?.moduleId;
                                                                        final cachedStore =
                                                                            Get.find<
                                                                                  StoreController
                                                                                >()
                                                                                .cartStore;
                                                                        print(
                                                                          "🛒 [CART SCREEN] 👉 'ADD MORE ITEMS' TAPPED! StoreID: $storeId, ModuleID: $moduleId, CachedStore: ${cachedStore?.name} (ID: ${cachedStore?.id})",
                                                                        );

                                                                        // If coming directly from store screen, simply pop back to it
                                                                        if (Get.previousRoute.contains(
                                                                              '/store',
                                                                            ) &&
                                                                            Get.find<
                                                                                      StoreController
                                                                                    >()
                                                                                    .store
                                                                                    ?.id ==
                                                                                storeId) {
                                                                          Get.back();
                                                                          return;
                                                                        }

                                                                        cartController.forcefullySetModule(
                                                                          cartController
                                                                              .cartList[0]
                                                                              .item!
                                                                              .moduleId!,
                                                                        );
                                                                        Get.toNamed(
                                                                          RouteHelper.getStoreRoute(
                                                                            id: storeId,
                                                                            page:
                                                                                'item',
                                                                          ),
                                                                          arguments: StoreScreen(
                                                                            store:
                                                                                cachedStore ??
                                                                                Store(
                                                                                  id: storeId,
                                                                                ),
                                                                            fromModule:
                                                                                false,
                                                                          ),
                                                                        );
                                                                      },
                                                                      icon: Icon(
                                                                        Icons
                                                                            .add_circle_outline_sharp,
                                                                        color: Theme.of(
                                                                          context,
                                                                        ).primaryColor,
                                                                      ),
                                                                      label: Text(
                                                                        'add_more_items'
                                                                            .tr,
                                                                        style: robotoMedium.copyWith(
                                                                          color: Theme.of(
                                                                            context,
                                                                          ).primaryColor,
                                                                          fontSize:
                                                                              Dimensions.fontSizeDefault,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  ExtraPackagingWidget(
                                                                    cartController:
                                                                        cartController,
                                                                  ),
                                                                  !ResponsiveHelper.isDesktop(
                                                                        context,
                                                                      )
                                                                      ? suggestedItemView(
                                                                          cartController
                                                                              .cartList,
                                                                        )
                                                                      : const SizedBox(),
                                                                ],
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                              height: Dimensions
                                                                  .paddingSizeSmall,
                                                            ),
                                                            !ResponsiveHelper.isDesktop(
                                                                  context,
                                                                )
                                                                ? pricingView(
                                                                    cartController,
                                                                    cartController
                                                                        .cartList[0]
                                                                        .item!,
                                                                  )
                                                                : const SizedBox(),
                                                          ],
                                                        ),
                                                      ),
                                                ResponsiveHelper.isDesktop(
                                                      context,
                                                    )
                                                    ? const SizedBox(
                                                        width: Dimensions
                                                            .paddingSizeSmall,
                                                      )
                                                    : const SizedBox(),
                                                ResponsiveHelper.isDesktop(
                                                      context,
                                                    )
                                                    ? Expanded(
                                                        flex: 4,
                                                        child: pricingView(
                                                          cartController,
                                                          cartController
                                                              .cartList[0]
                                                              .item!,
                                                        ),
                                                      )
                                                    : const SizedBox(),
                                              ],
                                            ),
                                            ResponsiveHelper.isDesktop(context)
                                                ? WebSuggestedItemViewWidget(
                                                    cartList:
                                                        cartController.cartList,
                                                  )
                                                : const SizedBox(),
                                            const SizedBox(
                                              height: Dimensions
                                                  .paddingSizeExtraOverLarge,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: _height),
                              ],
                            ),
                            onIsExtendedCallback: () {
                              Get.find<CartController>().setExpanded(true);
                              _getExpandedBottomSheetHeight();
                            },
                            onIsContractedCallback: () {
                              Get.find<CartController>().setExpanded(false);
                              setState(() {
                                _height = 0;
                              });
                            },
                            expandableContent: isDesktop
                                ? const SizedBox()
                                : Container(
                                    width: context.width,
                                    key: _widgetKey,
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).cardColor,
                                      borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(
                                          Dimensions.radiusDefault,
                                        ),
                                        topRight: Radius.circular(
                                          Dimensions.radiusDefault,
                                        ),
                                      ),
                                    ),
                                    child: Column(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(
                                            Dimensions.paddingSizeSmall,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Theme.of(context).cardColor,
                                            borderRadius:
                                                const BorderRadius.only(
                                                  topLeft: Radius.circular(
                                                    Dimensions.radiusDefault,
                                                  ),
                                                  topRight: Radius.circular(
                                                    Dimensions.radiusDefault,
                                                  ),
                                                ),
                                          ),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    'item_price'.tr,
                                                    style: robotoRegular,
                                                  ),
                                                  PriceConverter.convertAnimationPrice(
                                                    cartController.itemPrice,
                                                    textStyle: robotoRegular,
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                height:
                                                    cartController
                                                                .variationPrice >
                                                            0 &&
                                                        ModuleHelper.getModuleConfig(
                                                          cartController
                                                              .cartList
                                                              .first
                                                              .item!
                                                              .moduleType,
                                                        ).newVariation!
                                                    ? Dimensions
                                                          .paddingSizeSmall
                                                    : 0,
                                              ),
                                              cartController.variationPrice >
                                                          0 &&
                                                      ModuleHelper.getModuleConfig(
                                                        cartController
                                                            .cartList
                                                            .first
                                                            .item!
                                                            .moduleType,
                                                      ).newVariation!
                                                  ? Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Text(
                                                          'variations'.tr,
                                                          style: robotoRegular,
                                                        ),
                                                        PriceConverter.convertAnimationPrice(
                                                          cartController
                                                              .variationPrice,
                                                          textStyle:
                                                              robotoRegular,
                                                        ),
                                                      ],
                                                    )
                                                  : const SizedBox(),
                                              if (cartController
                                                      .itemDiscountPrice >
                                                  0) ...[
                                                const SizedBox(
                                                  height: Dimensions
                                                      .paddingSizeSmall,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      'discount'.tr,
                                                      style: robotoRegular,
                                                    ),
                                                    storeController.cartStore !=
                                                            null
                                                        ? PriceConverter.convertAnimationPrice(
                                                            cartController
                                                                .itemDiscountPrice,
                                                            textStyle:
                                                                robotoRegular,
                                                          )
                                                        : Text(
                                                            'calculating'.tr,
                                                            style:
                                                                robotoRegular,
                                                          ),
                                                  ],
                                                ),
                                              ],
                                              SizedBox(
                                                height:
                                                    splashController
                                                        .configModel!
                                                        .moduleConfig!
                                                        .module!
                                                        .addOn!
                                                    ? Dimensions
                                                          .paddingSizeSmall
                                                    : 0,
                                              ),
                                              splashController
                                                      .configModel!
                                                      .moduleConfig!
                                                      .module!
                                                      .addOn!
                                                  ? Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Text(
                                                          'addons'.tr,
                                                          style: robotoRegular,
                                                        ),
                                                        PriceConverter.convertAnimationPrice(
                                                          cartController.addOns,
                                                          textStyle:
                                                              robotoRegular,
                                                        ),
                                                      ],
                                                    )
                                                  : const SizedBox(),
                                              Builder(
                                                builder: (context) {
                                                  num taxPercent =
                                                      storeController
                                                          .cartStore
                                                          ?.tax ??
                                                      storeController
                                                          .store
                                                          ?.tax ??
                                                      0;
                                                  bool taxIncluded =
                                                      splashController
                                                          .configModel
                                                          ?.taxIncluded ==
                                                      1;
                                                  num orderAmount =
                                                      (cartController
                                                              .itemPrice -
                                                          cartController
                                                              .itemDiscountPrice) +
                                                      cartController
                                                          .variationPrice +
                                                      cartController.addOns;
                                                  num tax = 0;
                                                  if (taxPercent > 0) {
                                                    if (taxIncluded) {
                                                      tax =
                                                          orderAmount *
                                                          taxPercent /
                                                          (100 + taxPercent);
                                                    } else {
                                                      tax =
                                                          PriceConverter.calculation(
                                                            orderAmount,
                                                            taxPercent,
                                                            'percent',
                                                            1,
                                                          );
                                                    }
                                                    tax =
                                                        PriceConverter.toFixed(
                                                          tax,
                                                        );
                                                  }

                                                  if (tax <= 0 || taxIncluded) {
                                                    return const SizedBox();
                                                  }

                                                  return Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                          top: Dimensions
                                                              .paddingSizeSmall,
                                                        ),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Text(
                                                          '${taxIncluded ? 'vat_included'.tr : 'vat_tax'.tr} ($taxPercent%)',
                                                          style: robotoRegular,
                                                        ),
                                                        PriceConverter.convertAnimationPrice(
                                                          tax,
                                                          textStyle:
                                                              robotoRegular,
                                                        ),
                                                      ],
                                                    ),
                                                  );
                                                },
                                              ),
                                              GetBuilder<CheckoutController>(
                                                builder: (checkoutController) {
                                                  final distance =
                                                      checkoutController
                                                          .distance;
                                                  final extraCharge =
                                                      checkoutController
                                                          .extraCharge;
                                                  final store =
                                                      storeController
                                                          .cartStore ??
                                                      storeController.store;
                                                  final addressList =
                                                      _getAddressList(
                                                        addressList:
                                                            Get.find<
                                                                  AddressController
                                                                >()
                                                                .addressList,
                                                        store: store,
                                                        currentPosition:
                                                            _currentGpsPosition,
                                                      );
                                                  final userAddress =
                                                      _resolveSelectedAddress(
                                                        addressList:
                                                            addressList,
                                                        checkoutController:
                                                            checkoutController,
                                                        store: store,
                                                      );
                                                  num orderAmount =
                                                      (cartController
                                                              .itemPrice -
                                                          cartController
                                                              .itemDiscountPrice) +
                                                      cartController
                                                          .variationPrice +
                                                      cartController.addOns;
                                                  num rawDelivery =
                                                      _calculateOriginalDeliveryCharge(
                                                        store: store,
                                                        address: userAddress,
                                                        distance: distance,
                                                        extraCharge:
                                                            extraCharge,
                                                      );
                                                  final bool
                                                  isCalculatingDelivery =
                                                      (distance == null ||
                                                      distance == -1 ||
                                                      checkoutController
                                                          .isAddressLoading);

                                                  bool isFree =
                                                      !isCalculatingDelivery &&
                                                      _checkIsFreeDelivery(
                                                        store: store,
                                                        distance: distance,
                                                        orderAmount:
                                                            orderAmount,
                                                      );
                                                  num deliveryCharge = isFree
                                                      ? 0
                                                      : (rawDelivery >= 0
                                                            ? rawDelivery
                                                            : 0);

                                                  return const SizedBox();
                                                  if (false)
                                                    return Column(
                                                      children: [
                                                        Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Text(
                                                              'delivery_fee'.tr,
                                                              style:
                                                                  robotoRegular,
                                                            ),
                                                            isCalculatingDelivery
                                                                ? Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .min,
                                                                    children: [
                                                                      SizedBox(
                                                                        width:
                                                                            12,
                                                                        height:
                                                                            12,
                                                                        child: CircularProgressIndicator(
                                                                          strokeWidth:
                                                                              1.5,
                                                                          color: Theme.of(
                                                                            context,
                                                                          ).disabledColor,
                                                                        ),
                                                                      ),
                                                                      const SizedBox(
                                                                        width:
                                                                            6,
                                                                      ),
                                                                      Text(
                                                                        'calculating'
                                                                            .tr,
                                                                        style: robotoRegular.copyWith(
                                                                          color: Theme.of(
                                                                            context,
                                                                          ).disabledColor,
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  )
                                                                : (isFree ||
                                                                      (rawDelivery ==
                                                                              0 &&
                                                                          !isCalculatingDelivery))
                                                                ? Text(
                                                                    'free'.tr,
                                                                    style: robotoRegular.copyWith(
                                                                      color: Colors
                                                                          .green,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                    ),
                                                                  )
                                                                : PriceConverter.convertAnimationPrice(
                                                                    deliveryCharge,
                                                                    textStyle:
                                                                        robotoRegular,
                                                                  ),
                                                          ],
                                                        ),
                                                        if ((splashController
                                                                    .configModel
                                                                    ?.additionalChargeStatus ??
                                                                false) &&
                                                            (splashController
                                                                        .configModel
                                                                        ?.additionCharge !=
                                                                    null &&
                                                                (splashController
                                                                            .configModel
                                                                            ?.additionCharge ??
                                                                        0) >
                                                                    0)) ...[
                                                          const SizedBox(
                                                            height: Dimensions
                                                                .paddingSizeSmall,
                                                          ),
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Text(
                                                                splashController
                                                                        .configModel
                                                                        ?.additionalChargeName ??
                                                                    'additional_charge'
                                                                        .tr,
                                                                style:
                                                                    robotoRegular,
                                                              ),
                                                              PriceConverter.convertAnimationPrice(
                                                                splashController
                                                                    .configModel
                                                                    ?.additionCharge,
                                                                textStyle:
                                                                    robotoRegular,
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ],
                                                    );
                                                },
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                          ),
                        ),
                        ResponsiveHelper.isDesktop(context)
                            ? const SizedBox.shrink()
                            : CheckoutButton(
                                cartController: cartController,
                                availableList: cartController.availableList,
                                currentPosition: _currentGpsPosition,
                              ),
                      ],
                    )
                  : SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      child: SizedBox(
                        height: context.height * 0.8,
                        child: const NoDataScreen(
                          isCart: true,
                          text: '',
                          showFooter: true,
                        ),
                      ),
                    );
            },
          );
        },
      ),
    );
  }

  Widget pricingView(CartController cartController, Item item) {
    final splashController = Get.find<SplashController>();

    return Container(
      decoration: ResponsiveHelper.isDesktop(context)
          ? BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(
                ResponsiveHelper.isDesktop(context)
                    ? Dimensions.radiusDefault
                    : Dimensions.radiusSmall,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 5,
                  spreadRadius: 1,
                ),
              ],
            )
          : null,
      child: GetBuilder<StoreController>(
        builder: (storeController) {
          return Column(
            children: [
              const SizedBox(),

              ResponsiveHelper.isDesktop(context)
                  ? ExtraPackagingWidget(cartController: cartController)
                  : const SizedBox(),

              ResponsiveHelper.isDesktop(context)
                  ? Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: Dimensions.paddingSizeDefault,
                          vertical: Dimensions.paddingSizeSmall,
                        ),
                        child: Text(
                          'order_summary'.tr,
                          style: robotoBold.copyWith(
                            fontSize: Dimensions.fontSizeLarge,
                          ),
                        ),
                      ),
                    )
                  : const SizedBox(),

              !ResponsiveHelper.isDesktop(context) &&
                      splashController
                          .getModuleConfig(item.moduleType)
                          .newVariation! &&
                      (storeController.cartStore != null &&
                          (storeController.cartStore?.cutlery ?? false))
                  ? Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Dimensions.paddingSizeDefault,
                        vertical: Dimensions.paddingSizeSmall,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(Images.cutlery, height: 18, width: 18),
                          const SizedBox(width: Dimensions.paddingSizeDefault),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'add_cutlery'.tr,
                                  style: robotoMedium.copyWith(
                                    color: Theme.of(context).primaryColor,
                                  ),
                                ),
                                const SizedBox(
                                  height: Dimensions.paddingSizeExtraSmall,
                                ),
                                Text(
                                  'do_not_have_cutlery'.tr,
                                  style: robotoRegular.copyWith(
                                    color: Theme.of(context).disabledColor,
                                    fontSize: Dimensions.fontSizeSmall,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Transform.scale(
                            scale: 0.7,
                            child: CupertinoSwitch(
                              value: cartController.addCutlery,
                              activeTrackColor: Theme.of(context).primaryColor,
                              onChanged: (bool? value) {
                                cartController.updateCutlery();
                              },
                              inactiveTrackColor: Theme.of(
                                context,
                              ).primaryColor.withValues(alpha: 0.5),
                            ),
                          ),
                        ],
                      ),
                    )
                  : const SizedBox(),

              // /*
              // ResponsiveHelper.isDesktop(context)
              //     ? const SizedBox()
              //     : Container(
              //         decoration: BoxDecoration(
              //           color: Theme.of(context).cardColor,
              //           border: Border.all(
              //             color: Theme.of(context).primaryColor,
              //             width: 0.5,
              //           ),
              //         ),
              //         padding: const EdgeInsets.all(
              //           Dimensions.paddingSizeDefault,
              //         ),
              //         margin: ResponsiveHelper.isDesktop(context)
              //             ? const EdgeInsets.symmetric(
              //                 horizontal: Dimensions.paddingSizeDefault,
              //                 vertical: Dimensions.paddingSizeSmall,
              //               )
              //             : EdgeInsets.zero,
              //         child: Column(
              //           mainAxisSize: MainAxisSize.min,
              //           children: [
              //             InkWell(
              //               onTap: () {
              //                 if (ResponsiveHelper.isDesktop(context)) {
              //                   Get.dialog(
              //                     const Dialog(
              //                       child: NotAvailableBottomSheetWidget(),
              //                     ),
              //                   );
              //                 } else {
              //                   showModalBottomSheet(
              //                     context: context,
              //                     isScrollControlled: true,
              //                     backgroundColor: Colors.transparent,
              //                     builder: (con) =>
              //                         const NotAvailableBottomSheetWidget(),
              //                   );
              //                 }
              //               },
              //               child: Row(
              //                 children: [
              //                   Expanded(
              //                     child: Text(
              //                       'if_any_product_is_not_available'.tr,
              //                       style: robotoMedium,
              //                       maxLines: 2,
              //                       overflow: TextOverflow.ellipsis,
              //                     ),
              //                   ),
              //                   const Icon(
              //                     Icons.arrow_forward_ios_sharp,
              //                     size: 18,
              //                   ),
              //                 ],
              //               ),
              //             ),
              //             cartController.notAvailableIndex != -1
              //                 ? Row(
              //                     children: [
              //                       Text(
              //                         cartController
              //                             .notAvailableList[cartController
              //                                 .notAvailableIndex]
              //                             .tr,
              //                         style: robotoMedium.copyWith(
              //                           fontSize: Dimensions.fontSizeSmall,
              //                           color: Theme.of(context).primaryColor,
              //                         ),
              //                       ),
              //                       IconButton(
              //                         onPressed: () =>
              //                             cartController.setAvailableIndex(-1),
              //                         icon: const Icon(Icons.clear, size: 18),
              //                       ),
              //                     ],
              //                   )
              //                 : const SizedBox(),
              //           ],
              //         ),
              //       ),
              // ResponsiveHelper.isDesktop(context)
              //     ? const SizedBox()
              //     : const SizedBox(height: Dimensions.paddingSizeSmall),
              // */

              // Total
              ResponsiveHelper.isDesktop(context)
                  ? Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Dimensions.paddingSizeDefault,
                        vertical: Dimensions.paddingSizeSmall,
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('item_price'.tr, style: robotoRegular),
                              PriceConverter.convertAnimationPrice(
                                cartController.itemPrice,
                                textStyle: robotoRegular,
                              ),
                            ],
                          ),
                          SizedBox(
                            height: cartController.variationPrice > 0
                                ? Dimensions.paddingSizeSmall
                                : 0,
                          ),
                          splashController
                                      .getModuleConfig(item.moduleType)
                                      .newVariation! &&
                                  cartController.variationPrice > 0
                              ? Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('variations'.tr, style: robotoRegular),
                                    PriceConverter.convertAnimationPrice(
                                      cartController.variationPrice,
                                      textStyle: robotoRegular,
                                    ),
                                  ],
                                )
                              : const SizedBox(),
                          if (cartController.itemDiscountPrice > 0) ...[
                            const SizedBox(height: Dimensions.paddingSizeSmall),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('discount'.tr, style: robotoRegular),
                                storeController.cartStore != null
                                    ? PriceConverter.convertAnimationPrice(
                                        cartController.itemDiscountPrice,
                                        textStyle: robotoRegular,
                                      )
                                    : Text(
                                        'calculating'.tr,
                                        style: robotoRegular,
                                      ),
                              ],
                            ),
                          ],
                          SizedBox(
                            height:
                                splashController
                                        .configModel
                                        ?.moduleConfig
                                        ?.module
                                        ?.addOn ??
                                    false
                                ? 10
                                : 0,
                          ),
                          splashController
                                      .configModel
                                      ?.moduleConfig
                                      ?.module
                                      ?.addOn ??
                                  false
                              ? Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('addons'.tr, style: robotoRegular),
                                    PriceConverter.convertAnimationPrice(
                                      cartController.addOns,
                                      textStyle: robotoRegular,
                                    ),
                                  ],
                                )
                              : const SizedBox(),
                          Builder(
                            builder: (context) {
                              num taxPercent =
                                  storeController.cartStore?.tax ??
                                  storeController.store?.tax ??
                                  0;
                              bool taxIncluded =
                                  splashController.configModel?.taxIncluded ==
                                  1;
                              num orderAmount =
                                  (cartController.itemPrice -
                                      cartController.itemDiscountPrice) +
                                  cartController.variationPrice +
                                  cartController.addOns;
                              num tax = 0;
                              if (taxPercent > 0) {
                                if (taxIncluded) {
                                  tax =
                                      orderAmount *
                                      taxPercent /
                                      (100 + taxPercent);
                                } else {
                                  tax = PriceConverter.calculation(
                                    orderAmount,
                                    taxPercent,
                                    'percent',
                                    1,
                                  );
                                }
                                tax = PriceConverter.toFixed(tax);
                              }

                              if (tax <= 0 || taxIncluded) {
                                return const SizedBox();
                              }

                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '${taxIncluded ? 'vat_included'.tr : 'vat_tax'.tr} ($taxPercent%)',
                                      style: robotoRegular,
                                    ),
                                    PriceConverter.convertAnimationPrice(
                                      tax,
                                      textStyle: robotoRegular,
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                          GetBuilder<CheckoutController>(
                            builder: (checkoutController) {
                              final distance = checkoutController.distance;
                              final extraCharge =
                                  checkoutController.extraCharge;
                              final store =
                                  storeController.cartStore ??
                                  storeController.store;
                              final addressList = _getAddressList(
                                addressList:
                                    Get.find<AddressController>().addressList,
                                store: store,
                                currentPosition: _currentGpsPosition,
                              );
                              final userAddress = _resolveSelectedAddress(
                                addressList: addressList,
                                checkoutController: checkoutController,
                                store: store,
                              );

                              num orderAmount =
                                  (cartController.itemPrice -
                                      cartController.itemDiscountPrice) +
                                  cartController.variationPrice +
                                  cartController.addOns;
                              num rawDelivery =
                                  _calculateOriginalDeliveryCharge(
                                    store: store,
                                    address: userAddress,
                                    distance: distance,
                                    extraCharge: extraCharge,
                                  );

                              final bool isCalculatingDelivery =
                                  (distance == null ||
                                  distance == -1 ||
                                  checkoutController.isAddressLoading);

                              bool isFree =
                                  !isCalculatingDelivery &&
                                  _checkIsFreeDelivery(
                                    store: store,
                                    distance: distance,
                                    orderAmount: orderAmount,
                                  );
                              num deliveryCharge = isFree
                                  ? 0
                                  : (rawDelivery >= 0 ? rawDelivery : 0);

                              return const SizedBox();
                              if (false)
                                return Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'delivery_fee'.tr,
                                          style: robotoRegular,
                                        ),
                                        isCalculatingDelivery
                                            ? Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  SizedBox(
                                                    width: 12,
                                                    height: 12,
                                                    child:
                                                        CircularProgressIndicator(
                                                          strokeWidth: 1.5,
                                                          color: Theme.of(
                                                            context,
                                                          ).disabledColor,
                                                        ),
                                                  ),
                                                  const SizedBox(width: 6),
                                                  Text(
                                                    'calculating'.tr,
                                                    style: robotoRegular
                                                        .copyWith(
                                                          color: Theme.of(
                                                            context,
                                                          ).disabledColor,
                                                        ),
                                                  ),
                                                ],
                                              )
                                            : (isFree ||
                                                  (rawDelivery == 0 &&
                                                      !isCalculatingDelivery))
                                            ? Text(
                                                'free'.tr,
                                                style: robotoRegular.copyWith(
                                                  color: Colors.green,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              )
                                            : PriceConverter.convertAnimationPrice(
                                                deliveryCharge,
                                                textStyle: robotoRegular,
                                              ),
                                      ],
                                    ),
                                    if ((splashController
                                                .configModel
                                                ?.additionalChargeStatus ??
                                            false) &&
                                        (splashController
                                                    .configModel
                                                    ?.additionCharge !=
                                                null &&
                                            (splashController
                                                        .configModel
                                                        ?.additionCharge ??
                                                    0) >
                                                0)) ...[
                                      const SizedBox(height: 10),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            splashController
                                                    .configModel
                                                    ?.additionalChargeName ??
                                                'additional_charge'.tr,
                                            style: robotoRegular,
                                          ),
                                          PriceConverter.convertAnimationPrice(
                                            splashController
                                                .configModel
                                                ?.additionCharge,
                                            textStyle: robotoRegular,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ],
                                );
                            },
                          ),
                        ],
                      ),
                    )
                  : const SizedBox(),

              ResponsiveHelper.isDesktop(context)
                  ? CheckoutButton(
                      cartController: cartController,
                      availableList: cartController.availableList,
                      currentPosition: _currentGpsPosition,
                    )
                  : const SizedBox.shrink(),
            ],
          );
        },
      ),
    );
  }

  Widget suggestedItemView(List<CartModel> cartList) {
    return Container(
      decoration: BoxDecoration(color: Theme.of(context).cardColor),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GetBuilder<StoreController>(
            builder: (storeController) {
              List<Item>? suggestedItems;
              if (storeController.cartSuggestItemModel != null) {
                suggestedItems = [];
                List<int> cartIds = [];
                for (CartModel cartItem in cartList) {
                  cartIds.add(cartItem.item?.id ?? 0);
                }
                for (Item item
                    in storeController.cartSuggestItemModel?.items ?? []) {
                  if (!cartIds.contains(item.id)) {
                    suggestedItems.add(item);
                  }
                }
              }
              return storeController.cartSuggestItemModel != null &&
                      (suggestedItems?.isNotEmpty ?? false)
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: Dimensions.paddingSizeSmall),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: Dimensions.paddingSizeDefault,
                            vertical: Dimensions.paddingSizeExtraSmall,
                          ),
                          child: Text(
                            'you_may_also_like'.tr,
                            style: robotoMedium.copyWith(
                              fontSize: Dimensions.fontSizeDefault,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: ResponsiveHelper.isDesktop(context)
                              ? 160
                              : 130,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: suggestedItems?.length ?? 0,
                            physics: const BouncingScrollPhysics(),
                            padding: EdgeInsets.only(
                              left: ResponsiveHelper.isDesktop(context)
                                  ? Dimensions.paddingSizeExtraSmall
                                  : Dimensions.paddingSizeDefault,
                            ),
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: ResponsiveHelper.isDesktop(context)
                                    ? const EdgeInsets.symmetric(vertical: 20)
                                    : const EdgeInsets.symmetric(vertical: 10),
                                child: Container(
                                  width: ResponsiveHelper.isDesktop(context)
                                      ? 500
                                      : 300,
                                  padding: const EdgeInsets.only(
                                    right: Dimensions.paddingSizeSmall,
                                    left: Dimensions.paddingSizeExtraSmall,
                                  ),
                                  margin: const EdgeInsets.only(
                                    right: Dimensions.paddingSizeSmall,
                                  ),
                                  child: ItemWidget(
                                    isStore: false,
                                    item: suggestedItems![index],
                                    fromCartSuggestion: true,
                                    store: null,
                                    index: index,
                                    length: null,
                                    isCampaign: false,
                                    inStore: true,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    )
                  : const SizedBox();
            },
          ),
        ],
      ),
    );
  }

  Future<void> showReferAndEarnSnackBar() async {
    String text = 'your_referral_discount_added_on_your_first_order'.tr;
    if (Get.find<ProfileController>().userInfoModel != null &&
        (Get.find<ProfileController>().userInfoModel?.isValidForDiscount ??
            false)) {
      showCustomSnackBar(text, isError: false);
    }
  }
}

AddressModel? _resolveSelectedAddress({
  required List<AddressModel> addressList,
  required CheckoutController checkoutController,
  Store? store,
}) {
  if (addressList.isEmpty) {
    return AddressHelper.getUserAddressFromSharedPref();
  }

  // 1. If valid addressIndex is set in controller, respect it
  if (checkoutController.addressIndex != null &&
      checkoutController.addressIndex! >= 0 &&
      checkoutController.addressIndex! < addressList.length) {
    return addressList[checkoutController.addressIndex!];
  }

  // 2. Check if user's saved/preferred address in sharedPref exists in addressList
  AddressModel? currentPrefAddress =
      AddressHelper.getUserAddressFromSharedPref();
  if (currentPrefAddress != null) {
    int foundIdx = addressList.indexWhere(
      (element) =>
          (element.id != null &&
              currentPrefAddress.id != null &&
              element.id == currentPrefAddress.id) ||
          (element.latitude == currentPrefAddress.latitude &&
              element.longitude == currentPrefAddress.longitude),
    );
    if (foundIdx != -1) {
      checkoutController.setAddressIndex(foundIdx, isUpdate: false);
      return addressList[foundIdx];
    }
  }

  // 3. Otherwise default to index 0 (which is the nearest deliverable address)
  checkoutController.setAddressIndex(0, isUpdate: false);
  return addressList[0];
}

List<AddressModel> _getAddressList({
  required List<AddressModel>? addressList,
  required Store? store,
  Position? currentPosition,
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

  // Blinkit style nearest address sorting:
  // 1. Current GPS location if available
  // 2. Or Store location (closest address to the selected store)
  // 3. Or User's last selected address
  double? storeLat = double.tryParse(store?.latitude ?? '');
  double? storeLng = double.tryParse(store?.longitude ?? '');
  double? userLat = double.tryParse(userAddress?.latitude ?? '');
  double? userLng = double.tryParse(userAddress?.longitude ?? '');

  double? refLat = currentPosition?.latitude ?? storeLat ?? userLat;
  double? refLng = currentPosition?.longitude ?? storeLng ?? userLng;

  if (address.length > 1) {
    address.sort((a, b) {
      // 1. Deliverable addresses in store zone come first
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

      // 2. Sort by distance to nearest reference point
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
          deliveryCharge = deliveryCharge + extraCharge;
        }
        num finalFixedFee = PriceConverter.toFixed(deliveryCharge);
        if (kDebugMode) {
          debugPrint(
            '🚚 [CART_DELIVERY_FEE_CALC] Config Fixed Delivery Charge: ${configModel.deliveryChargeAmount} ﷼ | '
            'ExtraVehicleCharge: ${extraCharge ?? 0} ﷼ => '
            'DeliveryFee: $finalFixedFee ﷼',
          );
        }
        return finalFixedFee;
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
    num roundedDistance =
        double.tryParse(distance.toStringAsFixed(1)) ?? distance;
    deliveryCharge = roundedDistance * perKmCharge;
    if (deliveryCharge < minimumCharge) {
      deliveryCharge = minimumCharge;
    } else if (maximumCharge != null &&
        maximumCharge > 0 &&
        deliveryCharge > maximumCharge) {
      deliveryCharge = maximumCharge;
    }
  }

  if (store.selfDeliverySystem == 0 && extraCharge != null) {
    deliveryCharge = deliveryCharge + extraCharge;
  }

  if (store.selfDeliverySystem == 0 &&
      zoneData != null &&
      zoneData.increaseDeliveryFeeStatus == 1 &&
      deliveryCharge > 0) {
    deliveryCharge =
        deliveryCharge +
        (deliveryCharge * ((zoneData.increaseDeliveryFee ?? 0) / 100));
  }

  num finalFixedFee = PriceConverter.toFixed(deliveryCharge);
  if (kDebugMode) {
    debugPrint(
      '🚚 [CART_DELIVERY_FEE_CALC] Store: "${store.name}" (ID: ${store.id}) | '
      'Distance: ${distance != null && distance != -1 ? "${distance.toStringAsFixed(2)} km" : "calculating/null"} | '
      'Rate: $perKmCharge ﷼/km | Min: $minimumCharge ﷼ | Max: ${maximumCharge ?? "none"} ﷼ | '
      'ExtraVehicleCharge: ${extraCharge ?? 0} ﷼ => '
      'DeliveryFee: $finalFixedFee ﷼',
    );
  }
  return finalFixedFee;
}

bool _checkIsFreeDelivery({
  required Store? store,
  required num? distance,
  required num orderAmount,
}) {
  // If store not loaded yet or distance still calculating → never show Free prematurely
  if (store == null || distance == null || distance == -1) return false;

  final configModel = Get.find<SplashController>().configModel;
  bool isStoreCustomDelivery =
      (store.selfDeliverySystem == 1 && store.deliveryCharges == true);

  return (store.freeDelivery == true) ||
      (!isStoreCustomDelivery &&
          (configModel?.adminFreeDelivery?.status ?? false) &&
          (configModel?.adminFreeDelivery?.type ==
              'free_delivery_to_all_store')) ||
      (!isStoreCustomDelivery &&
          (configModel?.adminFreeDelivery?.status ?? false) &&
          (configModel?.adminFreeDelivery?.type ==
              'free_delivery_by_order_amount') &&
          (configModel!.adminFreeDelivery?.freeDeliveryOver != null &&
              orderAmount >=
                  configModel.adminFreeDelivery!.freeDeliveryOver!)) ||
      (!isStoreCustomDelivery &&
          (configModel?.adminFreeDelivery?.status ?? false) &&
          (configModel?.adminFreeDelivery?.type == 'free_delivery_by_min_km') &&
          (configModel!.adminFreeDelivery?.freeDeliveryKm != null &&
              (configModel.adminFreeDelivery?.freeDeliveryKm ?? 0) >=
                  distance)) ||
      (!isStoreCustomDelivery &&
          (configModel?.adminFreeDelivery?.status ?? false) &&
          (configModel?.adminFreeDelivery?.type == 'free_delivery_by_store') &&
          (configModel!.adminFreeDelivery?.storeIds != null &&
              configModel.adminFreeDelivery!.storeIds!.contains(store.id))) ||
      (Get.isRegistered<CouponController>() &&
          Get.find<CouponController>().freeDelivery);
}

class CheckoutButton extends StatelessWidget {
  const CheckoutButton({
    super.key,
    required this.cartController,
    required this.availableList,
    this.currentPosition,
  });
  final CartController cartController;
  final List<bool> availableList;
  final Position? currentPosition;

  @override
  Widget build(BuildContext context) {
    double? percentage;
    final splashController = Get.find<SplashController>();

    return Container(
      width: Dimensions.webMaxWidth,
      padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(
          ResponsiveHelper.isDesktop(context) ? Dimensions.radiusDefault : 0,
        ),
      ),
      child: GetBuilder<CheckoutController>(
        builder: (checkoutController) {
          final distance = checkoutController.distance;
          final extraCharge = checkoutController.extraCharge;
          final bool isCalculating =
              (checkoutController.isAddressLoading ||
              checkoutController.distance == -1 ||
              checkoutController.distance == null);

          return GetBuilder<StoreController>(
            builder: (storeController) {
              final adminFreeDelivery =
                  splashController.configModel?.adminFreeDelivery;
              final store = storeController.cartStore ?? storeController.store;
              final addressList = _getAddressList(
                addressList: Get.find<AddressController>().addressList,
                store: store,
                currentPosition: currentPosition,
              );
              final userAddress = _resolveSelectedAddress(
                addressList: addressList,
                checkoutController: checkoutController,
                store: store,
              );

              final originalDelivery = _calculateOriginalDeliveryCharge(
                store: store,
                address: userAddress,
                distance: distance,
                extraCharge: extraCharge,
              );

              num orderAmount =
                  (cartController.itemPrice -
                      cartController.itemDiscountPrice) +
                  cartController.variationPrice +
                  cartController.addOns;
              bool isStoreFree = FreeDeliveryHelper.isFreeDelivery(store);
              bool isFree =
                  !isCalculating &&
                  _checkIsFreeDelivery(
                    store: store,
                    distance: distance,
                    orderAmount: orderAmount,
                  );
              num deliveryFee = isFree
                  ? 0
                  : (originalDelivery >= 0 ? originalDelivery : 0);
              num taxPercent = store?.tax ?? 0;
              bool taxIncluded = splashController.configModel?.taxIncluded == 1;
              num tax = 0;
              if (taxPercent > 0) {
                if (taxIncluded) {
                  tax = orderAmount * taxPercent / (100 + taxPercent);
                } else {
                  tax = PriceConverter.calculation(
                    orderAmount,
                    taxPercent,
                    'percent',
                    1,
                  );
                }
                tax = PriceConverter.toFixed(tax);
              }
              num additionalCharge =
                  ((splashController.configModel?.additionalChargeStatus ??
                          false) &&
                      (splashController.configModel?.additionCharge != null &&
                          (splashController.configModel?.additionCharge ?? 0) >
                              0))
                  ? (splashController.configModel?.additionCharge ?? 0)
                  : 0;
              num itemSubTotal =
                  (cartController.itemPrice -
                      cartController.itemDiscountPrice) +
                  cartController.variationPrice +
                  cartController.addOns;

              num finalTotal =
                  itemSubTotal +
                  (taxIncluded ? 0 : tax) +
                  (isCalculating ? 0 : deliveryFee) +
                  additionalCharge;

              if (kDebugMode) {
                debugPrint(
                  '🛒 [CART_SCREEN_SUMMARY] '
                  'ItemSubTotal: $itemSubTotal ﷼ | '
                  'DeliveryFee: $deliveryFee ﷼ (${isFree ? "FREE" : "Paid"}) | '
                  'ServiceFee: $additionalCharge ﷼ | '
                  'Tax: $tax ﷼ => '
                  'TotalAmount: $finalTotal ﷼',
                );
              }

              if (!isCalculating &&
                  !isStoreFree &&
                  ((adminFreeDelivery?.status ?? false) &&
                      (adminFreeDelivery?.type ==
                          'free_delivery_by_order_amount') &&
                      (adminFreeDelivery?.freeDeliveryOver != null))) {
                percentage =
                    cartController.subTotal /
                    (adminFreeDelivery?.freeDeliveryOver ?? 1);
              }
              final isPercentage =
                  !isCalculating &&
                  (percentage?.print ?? 0) <= 1 &&
                  originalDelivery > 0;
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /* (percentage != null)
                      ? Column(
                          children: [
                            Row(
                              mainAxisAlignment: isPercentage
                                  ? MainAxisAlignment.start
                                  : MainAxisAlignment.end,
                              children: [
                                if (isPercentage)
                                  Image.asset(
                                    Images.percentTag,
                                    height: 20,
                                    width: 20,
                                  ),
                                if (isPercentage)
                                  const SizedBox(
                                    width: Dimensions.paddingSizeExtraSmall,
                                  ),
                                Text(
                                  PriceConverter.convertPrice(
                                    splashController
                                            .configModel!
                                            .adminFreeDelivery!
                                            .freeDeliveryOver! -
                                        cartController.subTotal,
                                  ),
                                  style: robotoMedium.copyWith(
                                    color: Theme.of(context).primaryColor,
                                  ),
                                ),
                                if (isPercentage)
                                  const SizedBox(
                                    width: Dimensions.paddingSizeExtraSmall,
                                  ),
                                Text(
                                  isPercentage
                                      ? 'more_for_free_delivery'.tr
                                      : 'free_delivery'.tr,
                                  style: robotoMedium.copyWith(
                                    color: Theme.of(context).disabledColor,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: Dimensions.paddingSizeExtraSmall,
                            ),
                            if (isPercentage)
                              LinearProgressIndicator(
                                backgroundColor: Theme.of(
                                  context,
                                ).primaryColor.withValues(alpha: 0.2),
                                value: percentage,
                              ),
                          ],
                        )
                      : const SizedBox(), */
                  ResponsiveHelper.isDesktop(context)
                      ? const Divider(height: 1)
                      : const SizedBox(),
                  const SizedBox(height: Dimensions.paddingSizeExtraSmall),
                  Padding(
                    padding: const EdgeInsets.only(
                      bottom: Dimensions.paddingSizeSmall,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'subtotal'.tr,
                              style: robotoBold.copyWith(
                                color: ResponsiveHelper.isDesktop(context)
                                    ? Theme.of(
                                        context,
                                      ).textTheme.bodyLarge?.color
                                    : Theme.of(context).primaryColor,
                                fontSize: Dimensions.fontSizeDefault,
                              ),
                            ),
                            if (taxIncluded && tax > 0)
                              Text(
                                '(${'vat_included'.tr})',
                                style: robotoRegular.copyWith(
                                  fontSize: Dimensions.fontSizeExtraSmall,
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                            if (isFree && !isCalculating)
                              Text(
                                'free_delivery'.tr,
                                style: robotoRegular.copyWith(
                                  fontSize: Dimensions.fontSizeExtraSmall,
                                  color: Colors.green,
                                ),
                              ),
                          ],
                        ),
                        isCalculating
                            ? Text(
                                'calculating'.tr,
                                style: robotoBold.copyWith(
                                  color: Theme.of(context).primaryColor,
                                  fontSize: Dimensions.fontSizeLarge,
                                ),
                              )
                            : PriceConverter.convertAnimationPrice(
                                cartController.subTotal,
                                textStyle: robotoBold.copyWith(
                                  color: Theme.of(context).primaryColor,
                                  fontSize: Dimensions.fontSizeLarge,
                                ),
                              ),
                      ],
                    ),
                  ),
                  ResponsiveHelper.isDesktop(context) &&
                          splashController
                              .getModuleConfig(
                                cartController.cartList[0].item?.moduleType,
                              )
                              .newVariation! &&
                          (storeController.cartStore != null &&
                              (storeController.cartStore?.cutlery ?? false))
                      ? Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 0,
                            vertical: 0,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                Images.cutlery,
                                height: 18,
                                width: 18,
                              ),
                              const SizedBox(
                                width: Dimensions.paddingSizeDefault,
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'add_cutlery'.tr,
                                      style: robotoMedium.copyWith(
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: Dimensions.paddingSizeExtraSmall,
                                    ),
                                    Text(
                                      'do_not_have_cutlery'.tr,
                                      style: robotoRegular.copyWith(
                                        color: Theme.of(context).disabledColor,
                                        fontSize: Dimensions.fontSizeSmall,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Transform.scale(
                                scale: 0.7,
                                child: CupertinoSwitch(
                                  value: cartController.addCutlery,
                                  activeTrackColor: Theme.of(
                                    context,
                                  ).primaryColor,
                                  onChanged: (bool? value) {
                                    cartController.updateCutlery();
                                  },
                                  inactiveTrackColor: Theme.of(
                                    context,
                                  ).primaryColor.withValues(alpha: 0.5),
                                ),
                              ),
                            ],
                          ),
                        )
                      : const SizedBox(),
                  ResponsiveHelper.isDesktop(context)
                      ? const SizedBox(height: Dimensions.paddingSizeSmall)
                      : const SizedBox(),
                  // /*
                  // !ResponsiveHelper.isDesktop(context)
                  //     ? const SizedBox()
                  //     : Container(
                  //         width: Dimensions.webMaxWidth,
                  //         decoration: BoxDecoration(
                  //           borderRadius: BorderRadius.circular(
                  //             Dimensions.radiusSmall,
                  //           ),
                  //           color: Theme.of(context).cardColor,
                  //           border: Border.all(
                  //             color: Theme.of(context).primaryColor,
                  //             width: 0.5,
                  //           ),
                  //         ),
                  //         padding: const EdgeInsets.all(
                  //           Dimensions.paddingSizeDefault,
                  //         ),
                  //         child: Column(
                  //           mainAxisSize: MainAxisSize.min,
                  //           children: [
                  //             InkWell(
                  //               onTap: () {
                  //                 if (ResponsiveHelper.isDesktop(context)) {
                  //                   Get.dialog(
                  //                     const Dialog(
                  //                       child: NotAvailableBottomSheetWidget(),
                  //                     ),
                  //                   );
                  //                 } else {
                  //                   showModalBottomSheet(
                  //                     context: context,
                  //                     isScrollControlled: true,
                  //                     backgroundColor: Colors.transparent,
                  //                     builder: (con) =>
                  //                         const NotAvailableBottomSheetWidget(),
                  //                   );
                  //                 }
                  //               },
                  //               child: Row(
                  //                 children: [
                  //                   Expanded(
                  //                     child: Text(
                  //                       'if_any_product_is_not_available'.tr,
                  //                       style: robotoMedium,
                  //                       maxLines: 2,
                  //                       overflow: TextOverflow.ellipsis,
                  //                     ),
                  //                   ),
                  //                   const Icon(
                  //                     Icons.keyboard_arrow_down,
                  //                     size: 18,
                  //                   ),
                  //                 ],
                  //               ),
                  //             ),
                  //             cartController.notAvailableIndex != -1
                  //                 ? Row(
                  //                     children: [
                  //                       Text(
                  //                         cartController
                  //                             .notAvailableList[cartController
                  //                                 .notAvailableIndex]
                  //                             .tr,
                  //                         style: robotoMedium.copyWith(
                  //                           fontSize: Dimensions.fontSizeSmall,
                  //                           color: Theme.of(
                  //                             context,
                  //                           ).primaryColor,
                  //                         ),
                  //                       ),
                  //                       IconButton(
                  //                         onPressed: () => cartController
                  //                             .setAvailableIndex(-1),
                  //                         icon: const Icon(
                  //                           Icons.clear,
                  //                           size: 18,
                  //                         ),
                  //                       ),
                  //                     ],
                  //                   )
                  //                 : const SizedBox(),
                  //           ],
                  //         ),
                  //       ),
                  // ResponsiveHelper.isDesktop(context)
                  //     ? const SizedBox(height: Dimensions.paddingSizeSmall)
                  //     : const SizedBox(),
                  // */
                  SafeArea(
                    child: CustomButton(
                      buttonText: 'proceed_to_checkout'.tr,
                      isLoading: isCalculating,
                      fontSize: ResponsiveHelper.isDesktop(context)
                          ? Dimensions.fontSizeSmall
                          : Dimensions.fontSizeLarge,
                      isBold: ResponsiveHelper.isDesktop(context)
                          ? false
                          : true,
                      radius: ResponsiveHelper.isDesktop(context)
                          ? Dimensions.radiusSmall
                          : Dimensions.radiusDefault,
                      onPressed: isCalculating
                          ? null
                          : () async {
                              if (!(cartController
                                          .cartList
                                          .first
                                          .item
                                          ?.scheduleOrder ??
                                      false) &&
                                  availableList.contains(false)) {
                                showCustomSnackBar(
                                  'one_or_more_product_unavailable'.tr,
                                );
                              } else {
                                if (splashController.module == null) {
                                  int i = 0;
                                  for (
                                    i = 0;
                                    i <
                                        (splashController.moduleList?.length ??
                                            0);
                                    i++
                                  ) {
                                    if (cartController
                                            .cartList[0]
                                            .item
                                            ?.moduleId ==
                                        splashController.moduleList![i].id) {
                                      break;
                                    }
                                  }
                                  splashController.setModule(
                                    splashController.moduleList![i],
                                  );
                                  HomeScreen.loadData(true);
                                }
                                Get.find<CouponController>().removeCouponData(
                                  false,
                                );

                                if (cartController.cartList.isNotEmpty &&
                                    cartController.cartList[0].item?.storeId !=
                                        null) {
                                  if (Get.find<StoreController>().store?.id !=
                                      cartController
                                          .cartList[0]
                                          .item
                                          ?.storeId) {
                                    await Get.find<StoreController>()
                                        .getStoreDetails(
                                          Store(
                                            id: cartController
                                                .cartList[0]
                                                .item!
                                                .storeId,
                                          ),
                                          false,
                                          fromCart: true,
                                        );
                                  }
                                }

                                Get.toNamed(
                                  RouteHelper.getCheckoutRoute('cart'),
                                );
                              }
                            },
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

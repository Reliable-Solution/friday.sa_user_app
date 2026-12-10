import 'dart:developer' as developer;
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:friday_sa/features/cart/controllers/cart_controller.dart';
import 'package:friday_sa/features/coupon/controllers/coupon_controller.dart';
import 'package:friday_sa/features/language/controllers/language_controller.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/store/controllers/store_controller.dart';
import 'package:friday_sa/features/profile/controllers/profile_controller.dart';
import 'package:friday_sa/api/api_client.dart';
import 'package:friday_sa/features/address/domain/models/address_model.dart';
import 'package:friday_sa/features/auth/controllers/auth_controller.dart';
import 'package:friday_sa/features/store/domain/models/store_model.dart';
import 'package:friday_sa/features/order/controllers/order_controller.dart';
import 'package:friday_sa/features/payment/controllers/dhamen_controller.dart';
import 'package:friday_sa/features/payment/domain/models/offline_method_model.dart';
import 'package:friday_sa/features/checkout/domain/models/place_order_body_model.dart';
import 'package:friday_sa/features/checkout/domain/models/timeslote_model.dart';
import 'package:friday_sa/features/checkout/domain/services/checkout_service_interface.dart';
import 'package:friday_sa/features/checkout/widgets/order_successfull_dialog.dart';
import 'package:friday_sa/features/checkout/widgets/partial_pay_dialog_widget.dart';
import 'package:friday_sa/features/dashboard/screens/dashboard_screen.dart';
import 'package:friday_sa/features/home/screens/home_screen.dart';
import 'package:friday_sa/helper/auth_helper.dart';
import 'package:friday_sa/helper/address_helper.dart';
import 'package:friday_sa/helper/free_delivery_helper.dart';
import 'package:friday_sa/features/location/controllers/location_controller.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/util/app_constants.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/api/api_checker.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';
import 'package:friday_sa/common/widgets/network_error_dialog.dart';
import 'package:universal_html/html.dart' as html;
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_analytics/firebase_analytics.dart';

class CheckoutController extends GetxController implements GetxService {
  CheckoutController({required this.checkoutServiceInterface});
  final CheckoutServiceInterface checkoutServiceInterface;

  final TextEditingController couponController = TextEditingController();
  final TextEditingController noteController = TextEditingController();
  final TextEditingController streetNumberController = TextEditingController();
  final TextEditingController houseController = TextEditingController();
  final TextEditingController floorController = TextEditingController();
  final TextEditingController tipController = TextEditingController();
  final FocusNode streetNode = FocusNode();
  final FocusNode houseNode = FocusNode();
  final FocusNode floorNode = FocusNode();

  String? countryDialCode =
      Get.find<AuthController>().getUserCountryCode().isNotEmpty
      ? Get.find<AuthController>().getUserCountryCode()
      : CountryCode.fromCountryCode(
              Get.find<SplashController>().configModel!.country!,
            ).dialCode ??
            Get.find<LocalizationController>().locale.countryCode;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  AddressModel? _guestAddress;
  AddressModel? get guestAddress => _guestAddress;

  int? _mostDmTipAmount;
  int? get mostDmTipAmount => _mostDmTipAmount;

  String _preferableTime = '';
  String get preferableTime => _preferableTime;

  List<OfflineMethodModel>? _offlineMethodList;
  List<OfflineMethodModel>? get offlineMethodList => _offlineMethodList;

  bool _isPartialPay = false;
  bool get isPartialPay => _isPartialPay;

  num _tips = 0.0;
  num get tips => _tips;

  int _selectedTips = 0;
  int get selectedTips => _selectedTips;

  Store? _store;
  Store? get store => _store;

  int? _addressIndex = 0;
  int? get addressIndex => _addressIndex;

  bool _isSmartAddressChecked = false;
  bool get isSmartAddressChecked => _isSmartAddressChecked;

  XFile? _orderAttachment;
  XFile? get orderAttachment => _orderAttachment;

  Uint8List? _rawAttachment;
  Uint8List? get rawAttachment => _rawAttachment;

  bool _acceptTerms = true;
  bool get acceptTerms => _acceptTerms;

  int _paymentMethodIndex = -1;
  int get paymentMethodIndex => _paymentMethodIndex;

  int _selectedDateSlot = 0;
  int get selectedDateSlot => _selectedDateSlot;

  int _selectedTimeSlot = 0;
  int get selectedTimeSlot => _selectedTimeSlot;

  num? _distance;
  num? get distance => _distance;

  List<TimeSlotModel>? _timeSlots;
  List<TimeSlotModel>? get timeSlots => _timeSlots;

  List<TimeSlotModel>? _allTimeSlots;

  List<XFile> _pickedPrescriptions = [];
  List<XFile> get pickedPrescriptions => _pickedPrescriptions;

  num? _extraCharge;
  num? get extraCharge => _extraCharge;

  bool _isAddressLoading = false;
  bool get isAddressLoading => _isAddressLoading;

  void setAddressLoading(bool loading, {bool notify = true}) {
    _isAddressLoading = loading;
    if (notify) {
      update();
    }
  }

  String? _orderType = 'delivery';
  String? get orderType => _orderType;

  num _viewTotalPrice = 0;
  num? get viewTotalPrice => _viewTotalPrice;

  int _selectedOfflineBankIndex = 0;
  int get selectedOfflineBankIndex => _selectedOfflineBankIndex;

  int _selectedInstruction = -1;
  int get selectedInstruction => _selectedInstruction;

  bool _isDmTipSave = false;
  bool get isDmTipSave => _isDmTipSave;

  String? _digitalPaymentName;
  String? get digitalPaymentName => _digitalPaymentName;

  bool _canShowTipsField = false;
  bool get canShowTipsField => _canShowTipsField;

  bool _isExpanded = false;
  bool get isExpanded => _isExpanded;

  bool _isExpand = false;
  bool get isExpand => _isExpand;

  void initAdditionData() {
    noteController.clear();
    _selectedInstruction = -1;
  }

  Future<void> initCheckoutDataWithStore(
    Store existingStore, {
    bool fromCart = false,
    bool notify = true,
  }) async {
    Get.find<CouponController>().removeCouponData(false);
    if (!fromCart) {
      clearPrevData();
    }
    _store = existingStore;
    initializeTimeSlot(_store!);
    setOrderType(
      _store?.delivery ?? true ? 'delivery' : 'take_away',
      notify: false,
    );
    if (notify) {
      update();
    }

    if (!fromCart || _distance == -1) {
      AddressModel? address = AddressHelper.getUserAddressFromSharedPref();
      if (address != null && address.latitude != null) {
        if (address.zoneData == null || address.zoneData!.isEmpty) {
          setAddressLoading(true);
          var zoneResp = await Get.find<LocationController>().getZone(
            address.latitude,
            address.longitude,
            false,
          );
          if (zoneResp.isSuccess) {
            address.zoneData = zoneResp.zoneData;
            await AddressHelper.saveUserAddressInSharedPref(address);
          }
        }
        double? originLat = double.tryParse(address.latitude ?? '');
        double? originLng = double.tryParse(address.longitude ?? '');
        double? destLat = double.tryParse(_store?.latitude ?? '');
        double? destLng = double.tryParse(_store?.longitude ?? '');
        if (originLat != null &&
            originLng != null &&
            destLat != null &&
            destLng != null) {
          await getDistanceInKM(
            LatLng(originLat, originLng),
            LatLng(destLat, destLng),
          );
        }
      }
      setAddressLoading(false);
      update();
    }
  }

  Future<void> initCheckoutData(int? storeId, {bool fromCart = false}) async {
    Get.find<CouponController>().removeCouponData(false);
    if (!fromCart) {
      clearPrevData();
    }
    _store = await Get.find<StoreController>().getStoreDetails(
      Store(id: storeId),
      false,
      fromCart: true,
    );
    initializeTimeSlot(_store!);

    if (!fromCart || _distance == -1) {
      AddressModel? address = AddressHelper.getUserAddressFromSharedPref();
      if (address != null && address.latitude != null) {
        if (address.zoneData == null || address.zoneData!.isEmpty) {
          setAddressLoading(true);
          var zoneResp = await Get.find<LocationController>().getZone(
            address.latitude,
            address.longitude,
            false,
          );
          if (zoneResp.isSuccess) {
            address.zoneData = zoneResp.zoneData;
            await AddressHelper.saveUserAddressInSharedPref(address);
          }
        }
        double? originLat = double.tryParse(address.latitude ?? '');
        double? originLng = double.tryParse(address.longitude ?? '');
        double? destLat = double.tryParse(_store?.latitude ?? '');
        double? destLng = double.tryParse(_store?.longitude ?? '');
        if (originLat != null &&
            originLng != null &&
            destLat != null &&
            destLng != null) {
          await getDistanceInKM(
            LatLng(originLat, originLng),
            LatLng(destLat, destLng),
          );
        }
      }
      setAddressLoading(false);
      update();
    }
  }

  void showTipsField() {
    _canShowTipsField = !_canShowTipsField;
    update();
  }

  Future<void> addTips(num tips) async {
    _tips = tips;
    update();
  }

  void expandedUpdate(bool status) {
    _isExpanded = status;
    update();
  }

  void setPaymentMethod(int index, {bool isUpdate = true}) {
    _paymentMethodIndex = index;
    if (isUpdate) {
      update();
    }
  }

  void changeDigitalPaymentName(String name, {bool willUpdate = true}) {
    _digitalPaymentName = name;
    if (willUpdate) {
      update();
    }
  }

  void setOrderType(String? type, {bool notify = true}) {
    _orderType = type;
    if (notify) {
      update();
    }
  }

  void changePartialPayment({bool isUpdate = true}) {
    _isPartialPay = !_isPartialPay;
    if (isUpdate) {
      update();
    }
  }

  void setAddressIndex(int? index, {bool isUpdate = true}) {
    _addressIndex = index;
    _isSmartAddressChecked = true;
    if (isUpdate) {
      update();
    }
  }

  Future<void> checkSmartAddressSelection(List<AddressModel> addresses) async {
    if (_isSmartAddressChecked || addresses.isEmpty) return;
    _isSmartAddressChecked = true;
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.always ||
          permission == LocationPermission.whileInUse) {
        Position position;
        try {
          position = await Geolocator.getCurrentPosition(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.medium,
            ),
          ).timeout(const Duration(seconds: 2));
        } catch (_) {
          position =
              await Geolocator.getLastKnownPosition() ??
              Position(
                latitude: double.tryParse(addresses[0].latitude ?? '0') ?? 0.0,
                longitude:
                    double.tryParse(addresses[0].longitude ?? '0') ?? 0.0,
                timestamp: DateTime.now(),
                accuracy: 0.0,
                altitude: 0.0,
                heading: 0.0,
                speed: 0.0,
                speedAccuracy: 0.0,
                headingAccuracy: 0.0,
                altitudeAccuracy: 0.0,
              );
        }
        double closestDistance = double.infinity;
        int closestIndex = -1;

        debugPrint('=== Smart Location Check Started ===');
        debugPrint(
          'User Live GPS: Lat: ${position.latitude}, Lng: ${position.longitude}',
        );
        debugPrint('Current Store Zone ID: ${store?.zoneId}');

        // Loop starts from 1 because index 0 is the temporary current/active location
        for (int i = 1; i < addresses.length; i++) {
          // If store is present, skip addresses from completely different zones
          if (store != null && store!.zoneId != null) {
            if (addresses[i].zoneIds != null &&
                addresses[i].zoneIds!.isNotEmpty &&
                !addresses[i].zoneIds!.contains(store!.zoneId)) {
              debugPrint(
                'Saved Address [$i] (${addresses[i].address}): Skipped because Zone ${addresses[i].zoneIds} does not match Store Zone ${store!.zoneId}',
              );
              continue;
            }
          }

          double? lat = double.tryParse(addresses[i].latitude ?? '');
          double? lng = double.tryParse(addresses[i].longitude ?? '');
          if (lat != null && lng != null) {
            double distance = Geolocator.distanceBetween(
              position.latitude,
              position.longitude,
              lat,
              lng,
            );
            debugPrint(
              'Saved Address [$i] (${addresses[i].addressType}): Distance is $distance meters',
            );
            if (distance < closestDistance) {
              closestDistance = distance;
              closestIndex = i;
            }
          }
        }

        // Threshold check: 500 meters
        int chosenIndex = (closestIndex != -1 && closestDistance <= 500)
            ? closestIndex
            : 0;
        _addressIndex = chosenIndex;
        update();

        if (chosenIndex < addresses.length) {
          AddressModel targetAddress = addresses[chosenIndex];
          double? originLat = double.tryParse(targetAddress.latitude ?? '');
          double? originLng = double.tryParse(targetAddress.longitude ?? '');
          double? destLat = double.tryParse(store?.latitude ?? '');
          double? destLng = double.tryParse(store?.longitude ?? '');
          if (originLat != null &&
              originLng != null &&
              destLat != null &&
              destLng != null) {
            setAddressLoading(true);
            if (targetAddress.zoneData == null ||
                targetAddress.zoneData!.isEmpty) {
              var zoneResp = await Get.find<LocationController>().getZone(
                targetAddress.latitude,
                targetAddress.longitude,
                false,
              );
              if (zoneResp.isSuccess) {
                targetAddress.zoneData = zoneResp.zoneData;
              }
            }
            await getDistanceInKM(
              LatLng(originLat, originLng),
              LatLng(destLat, destLng),
            );
            setAddressLoading(false);
          }
        }
      } else {
        debugPrint('Location permission not granted. Defaulting to Index 0');
        _addressIndex = 0;
        update();
        if (addresses.isNotEmpty) {
          AddressModel targetAddress = addresses[0];
          double? originLat = double.tryParse(targetAddress.latitude ?? '');
          double? originLng = double.tryParse(targetAddress.longitude ?? '');
          double? destLat = double.tryParse(store?.latitude ?? '');
          double? destLng = double.tryParse(store?.longitude ?? '');
          if (originLat != null &&
              originLng != null &&
              destLat != null &&
              destLng != null) {
            setAddressLoading(true);
            if (targetAddress.zoneData == null ||
                targetAddress.zoneData!.isEmpty) {
              var zoneResp = await Get.find<LocationController>().getZone(
                targetAddress.latitude,
                targetAddress.longitude,
                false,
              );
              if (zoneResp.isSuccess) {
                targetAddress.zoneData = zoneResp.zoneData;
              }
            }
            await getDistanceInKM(
              LatLng(originLat, originLng),
              LatLng(destLat, destLng),
            );
            setAddressLoading(false);
          }
        }
      }
    } catch (e) {
      debugPrint('Error in checkSmartAddressSelection: $e');
    }
  }

  void setGuestAddress(AddressModel? address, {bool isUpdate = true}) {
    _guestAddress = address;
    if (isUpdate) {
      update();
    }
  }

  Future<void> getDmTipMostTapped() async {
    _mostDmTipAmount = await checkoutServiceInterface.getDmTipMostTapped();
    update();
  }

  void setPreferenceTimeForView(String time, {bool isUpdate = true}) {
    _preferableTime = time;
    if (isUpdate) {
      update();
    }
  }

  Future<void> getOfflineMethodList() async {
    _offlineMethodList = null;
    _offlineMethodList = await checkoutServiceInterface.getOfflineMethodList();
    update();
  }

  void updateTips(int index, {bool notify = true}) {
    _selectedTips = index;
    if (_selectedTips == 0 || _selectedTips == 5) {
      _tips = 0;
    } else {
      _tips = num.parse(AppConstants.tips[index]);
    }
    if (notify) {
      update();
    }
  }

  void saveSharedPrefDmTipIndex(String i) {
    checkoutServiceInterface.saveSharedPrefDmTipIndex(i);
  }

  String getSharedPrefDmTipIndex() {
    return checkoutServiceInterface.getSharedPrefDmTipIndex();
  }

  void setTotalAmount(num amount) {
    _viewTotalPrice = amount;
  }

  void clearPrevData() {
    _isLoading = false;
    _addressIndex = 0;
    _isSmartAddressChecked = false;
    _acceptTerms = true;
    _paymentMethodIndex = -1;
    _selectedDateSlot = 0;
    _selectedTimeSlot = 0;
    _distance = -1;
    _isAddressLoading = false;
    _orderAttachment = null;
    _rawAttachment = null;
  }

  Future<void> initializeTimeSlot(Store store) async {
    _timeSlots = await checkoutServiceInterface.initializeTimeSlot(
      store,
      Get.find<SplashController>().configModel!.scheduleOrderSlotDuration,
    );
    _allTimeSlots = await checkoutServiceInterface.initializeTimeSlot(
      store,
      Get.find<SplashController>().configModel!.scheduleOrderSlotDuration,
    );

    _validateSlot(
      _allTimeSlots!,
      0,
      store.orderPlaceToScheduleInterval,
      notify: false,
    );
  }

  void _validateSlot(
    List<TimeSlotModel> slots,
    int dateIndex,
    int? interval, {
    bool notify = true,
  }) {
    _timeSlots = checkoutServiceInterface.validateTimeSlot(
      slots,
      dateIndex,
      interval,
      Get.find<SplashController>()
          .configModel!
          .moduleConfig!
          .module!
          .orderPlaceToScheduleInterval,
    );

    if (notify) {
      update();
    }
  }

  Future<void> pickPrescriptionImage({
    required bool isRemove,
    required bool isCamera,
  }) async {
    if (isRemove) {
      _pickedPrescriptions = [];
    } else {
      XFile? xFile = await ImagePicker().pickImage(
        source: isCamera ? ImageSource.camera : ImageSource.gallery,
        imageQuality: 50,
      );
      if (xFile != null) {
        _pickedPrescriptions.add(xFile);
      }
      update();
    }
  }

  void removePrescriptionImage(int index) {
    _pickedPrescriptions.removeAt(index);
    update();
  }

  bool isStoreClosed(bool today, bool active, List<Schedules>? schedules) {
    return Get.find<StoreController>().isStoreClosed(today, active, schedules);
  }

  bool isStoreOpenNow(bool active, List<Schedules>? schedules) {
    return Get.find<StoreController>().isStoreOpenNow(active, schedules);
  }

  Future<num?> getDistanceInKM(
    LatLng originLatLng,
    LatLng destinationLatLng, {
    bool isDuration = false,
    bool fromDashboard = false,
  }) async {
    // Keep distance as -1 (calculating) initially so we do not show intermediate value that blinks
    _distance = -1;

    debugPrint(
      '===>>> Origin: ${originLatLng.latitude}, ${originLatLng.longitude}',
    );
    debugPrint(
      '===>>> Destination: ${destinationLatLng.latitude}, ${destinationLatLng.longitude}',
    );

    Response response;
    try {
      // 1. Fetch exact Google Routing API with a 1.5 second timeout limit
      response = await checkoutServiceInterface
          .getDistanceInMeter(originLatLng, destinationLatLng)
          .timeout(const Duration(milliseconds: 1500));
    } catch (_) {
      // 2. Fallback to instant mathematical geolocator distance if network request times out or fails
      response = const Response(statusCode: 408, statusText: "Timeout");
    }

    try {
      if (response.statusCode == 200 && response.body['status'] == 'OK') {
        if (isDuration) {
          final String duration = response.body['duration'] as String;
          num parsedDuration = parseDuration(duration);
          _distance = parsedDuration / 3600;
        } else {
          final num distanceMater = response.body['distanceMeters'] as num;
          _distance = distanceMater / 1000;
        }
        debugPrint('===>>> Distance API Success: $_distance km');
      } else {
        debugPrint(
          '===>>> Distance API Failed or Status not OK: ${response.body['status']}',
        );
        if (!isDuration) {
          _distance =
              Geolocator.distanceBetween(
                originLatLng.latitude,
                originLatLng.longitude,
                destinationLatLng.latitude,
                destinationLatLng.longitude,
              ) /
              1000;
          debugPrint('===>>> Fallback Geolocator Distance: $_distance km');
        }
      }
    } catch (e) {
      debugPrint('===>>> Distance Calculation Error: $e');
      if (!isDuration) {
        _distance =
            Geolocator.distanceBetween(
              originLatLng.latitude,
              originLatLng.longitude,
              destinationLatLng.latitude,
              destinationLatLng.longitude,
            ) /
            1000;
        debugPrint('===>>> Catch Fallback Geolocator Distance: $_distance km');
      }
    }
    if (!fromDashboard) {
      await _getExtraCharge(_distance);
    }
    update();
    return _distance;
  }

  num parseDuration(String duration) {
    return num.tryParse(duration.replaceAll('s', '')) ?? 0.0;
  }

  Future<num?> _getExtraCharge(num? distance) async {
    _extraCharge = null;
    _extraCharge = await checkoutServiceInterface.getExtraCharge(distance);
    if (distance != null && _extraCharge != null) {
      FreeDeliveryHelper.setExtraVehicleCharge(distance, _extraCharge!);
    }
    return _extraCharge;
  }

  Future<bool> checkBalanceStatus(num totalPrice, num discount) async {
    totalPrice = totalPrice - discount;
    if (isPartialPay) {
      changePartialPayment();
    }
    setPaymentMethod(-1);
    if ((Get.find<ProfileController>().userInfoModel!.walletBalance! <
            totalPrice) &&
        (Get.find<ProfileController>().userInfoModel!.walletBalance! != 0.0)) {
      Get.dialog(
        PartialPayDialogWidget(isPartialPay: true, totalPrice: totalPrice),
        useSafeArea: false,
      );
    } else {
      Get.dialog(
        PartialPayDialogWidget(isPartialPay: false, totalPrice: totalPrice),
        useSafeArea: false,
      );
    }
    update();
    return true;
  }

  void selectOfflineBank(int index, {bool canUpdate = true}) {
    _selectedOfflineBankIndex = index;
    if (canUpdate) {
      update();
    }
  }

  void setInstruction(int index) {
    if (_selectedInstruction == index) {
      _selectedInstruction = -1;
    } else {
      _selectedInstruction = index;
    }
    update();
  }

  void toggleDmTipSave() {
    _isDmTipSave = !_isDmTipSave;
    update();
  }

  void stopLoader({bool canUpdate = true}) {
    _isLoading = false;
    if (canUpdate) {
      update();
    }
  }

  Future<String> placeOrder(
    PlaceOrderBodyModel placeOrderBody,
    int? zoneID,
    num amount,
    num? maximumCodOrderAmount,
    bool fromCart,
    bool isCashOnDeliveryActive,
    List<XFile>? orderAttachment, {
    bool isOfflinePay = false,
  }) async {
    if (_isLoading) {
      return '';
    }
    _isLoading = true;
    update();
    String orderID = '';
    String userID = '';

    try {
      List<MultipartBody>? multiParts = [];
      for (XFile file in orderAttachment!) {
        multiParts.add(MultipartBody('order_attachment[]', file));
      }

      developer.log(
        '📦 [PLACE_ORDER_REQUEST_BODY] => ${placeOrderBody.toJson()}',
        name: 'PLACE_ORDER',
      );
      debugPrint('[PLACE_ORDER] 📦 [PLACE_ORDER_REQUEST_BODY] => ${placeOrderBody.toJson()}');

      Response response = await checkoutServiceInterface.placeOrder(
        placeOrderBody,
        multiParts,
      );

      developer.log(
        '📦 [PLACE_ORDER_RESPONSE] => status: ${response.statusCode}, body: ${response.body}',
        name: 'PLACE_ORDER',
      );
      debugPrint('[PLACE_ORDER] 📦 [PLACE_ORDER_RESPONSE] => status: ${response.statusCode}, body: ${response.body}');
      if (response.statusCode == 200) {
        String? message = response.body['message'];
        orderID = response.body['order_id'].toString();
        if (response.body['user_id'] != null) {
          userID = response.body['user_id'].toString();
        }

        if (!isOfflinePay) {
          await callback(
            true,
            message,
            orderID,
            zoneID,
            amount,
            maximumCodOrderAmount,
            fromCart,
            isCashOnDeliveryActive,
            placeOrderBody.contactPersonNumber,
            userID,
          );
        } else {
          stopLoader();
          Get.find<CartController>().getCartDataOnline();
        }
        _orderAttachment = null;
        _rawAttachment = null;
        if (kDebugMode) {
          debugPrint('-------- Order placed successfully $orderID ----------');
        }
      } else if (response.statusCode == 1 || response.statusCode == 0) {
        stopLoader();
        ApiChecker.showNetworkDialog(isSlowInternet: false);
      } else {
        stopLoader();
        if (!isOfflinePay) {
          await callback(
            false,
            response.statusText,
            '-1',
            zoneID,
            amount,
            maximumCodOrderAmount,
            fromCart,
            isCashOnDeliveryActive,
            placeOrderBody.contactPersonNumber,
            userID,
          );
        } else {
          showCustomSnackBar(_getSanitizedErrorMessage(response.statusText));
        }
      }
    } catch (e) {
      stopLoader();
      debugPrint('🔴 [PLACE_ORDER] Error: $e');
      final errorStr = e.toString().toLowerCase();
      if (errorStr.contains('socket') ||
          errorStr.contains('network') ||
          errorStr.contains('connection') ||
          errorStr.contains('handshake') ||
          errorStr.contains('failed host lookup')) {
        ApiChecker.showNetworkDialog(isSlowInternet: false);
      } else {
        showCustomSnackBar('something_went_wrong'.tr);
      }
    }
    update();

    return orderID;
  }

  Future<void> placePrescriptionOrder(
    int? storeId,
    int? zoneID,
    num? distance,
    String address,
    String longitude,
    String latitude,
    String note,
    List<XFile> orderAttachment,
    String dmTips,
    String deliveryInstruction,
    num orderAmount,
    num maxCodAmount,
    bool fromCart,
    bool isCashOnDeliveryActive,
  ) async {
    if (_isLoading) {
      return;
    }
    _isLoading = true;
    update();

    try {
      List<MultipartBody> multiParts = [];
      for (XFile file in orderAttachment) {
        multiParts.add(MultipartBody('order_attachment[]', file));
      }
      Response response = await checkoutServiceInterface.placePrescriptionOrder(
        storeId,
        distance,
        address,
        longitude,
        latitude,
        note,
        multiParts,
        dmTips,
        deliveryInstruction,
      );
      if (response.statusCode == 200) {
        String? message = response.body['message'];
        String orderID = response.body['order_id'].toString();
        await callback(
          true,
          message,
          orderID,
          zoneID,
          orderAmount,
          maxCodAmount,
          fromCart,
          isCashOnDeliveryActive,
          null,
          '',
        );
        _orderAttachment = null;
        _rawAttachment = null;
        if (kDebugMode) {
          debugPrint('-------- Order placed successfully $orderID ----------');
        }
      } else {
        stopLoader();
        await callback(
          false,
          response.statusText,
          '-1',
          zoneID,
          orderAmount,
          maxCodAmount,
          fromCart,
          isCashOnDeliveryActive,
          null,
          '',
        );
      }
    } catch (e) {
      stopLoader();
      debugPrint('🔴 [PLACE_PRESCRIPTION_ORDER] Error: $e');
      showCustomSnackBar('something_went_wrong'.tr);
    }
    update();
  }

  Future<void> callback(
    bool isSuccess,
    String? message,
    String orderID,
    int? zoneID,
    num amount,
    num? maximumCodOrderAmount,
    bool fromCart,
    bool isCashOnDeliveryActive,
    String? contactNumber,
    String userID,
  ) async {
    if (isSuccess) {
      if (paymentMethodIndex == 2) {
        bool isElm =
            digitalPaymentName?.toLowerCase().contains('elm') == true ||
            digitalPaymentName?.toLowerCase().contains('dhamen') == true ||
            digitalPaymentName?.toLowerCase().contains('apple') == true;

        if (isElm) {
          String? paymentMethod;
          if (digitalPaymentName?.toLowerCase().contains('apple') == true) {
            paymentMethod = 'apple_pay';
          } else if (digitalPaymentName?.toLowerCase().contains('card') == true) {
            paymentMethod = 'card';
          } else {
            paymentMethod = null;
          }
          await handleNativeElmFlow(orderID, contactNumber, userID, fromCart, paymentMethod: paymentMethod);
          return;
        } else if (GetPlatform.isWeb) {
          stopLoader(canUpdate: false);
          // Get.back();
          await Get.find<AuthController>().saveGuestNumber(contactNumber ?? '');
          String? hostname = html.window.location.hostname;
          String protocol = html.window.location.protocol;
          String selectedUrl;
          selectedUrl =
              '${AppConstants.baseUrl}/payment-mobile?order_id=$orderID&&customer_id=${Get.find<ProfileController>().userInfoModel?.id ?? (userID.isNotEmpty ? userID : AuthHelper.getGuestId())}'
              '&payment_method=$digitalPaymentName&payment_platform=web&&callback=$protocol//$hostname${RouteHelper.orderSuccess}?id=$orderID&status=';

          if (fromCart) {
            Get.find<CartController>().clearCartList();
          }
          setGuestAddress(null);
          if (!Get.find<OrderController>().showBottomSheet) {
            Get.find<OrderController>().showRunningOrders(canUpdate: false);
          }
          if (isDmTipSave) {
            saveSharedPrefDmTipIndex(selectedTips.toString());
          }
          HomeScreen.loadData(true);
          html.window.open(selectedUrl, "_self");
        } else {
          stopLoader(canUpdate: false);
          Get.offNamed(
            RouteHelper.getPaymentRoute(
              orderID,
              Get.find<ProfileController>().userInfoModel?.id ??
                  (userID.isNotEmpty ? int.parse(userID) : 0),
              orderType,
              amount,
              isCashOnDeliveryActive,
              digitalPaymentName,
              guestId: userID.isNotEmpty ? userID : AuthHelper.getGuestId(),
              contactNumber: contactNumber,
            ),
          );
          if (fromCart) {
            Get.find<CartController>().clearCartList();
          }
          setGuestAddress(null);
          if (!Get.find<OrderController>().showBottomSheet) {
            Get.find<OrderController>().showRunningOrders(canUpdate: false);
          }
          if (isDmTipSave) {
            saveSharedPrefDmTipIndex(selectedTips.toString());
          }
          HomeScreen.loadData(true);
        }
      } else {
        if (fromCart) {
          Get.find<CartController>().clearCartList();
        }
        setGuestAddress(null);
        if (!Get.find<OrderController>().showBottomSheet) {
          Get.find<OrderController>().showRunningOrders(canUpdate: false);
        }
        if (isDmTipSave) {
          saveSharedPrefDmTipIndex(selectedTips.toString());
        }
        HomeScreen.loadData(true);
        num total =
            (amount / 100) *
            Get.find<SplashController>()
                .configModel!
                .loyaltyPointItemPurchasePoint!;
        if (AuthHelper.isLoggedIn()) {
          Get.find<AuthController>().saveEarningPoint(total.toStringAsFixed(0));
        }
        if (ResponsiveHelper.isDesktop(Get.context) &&
            AuthHelper.isLoggedIn()) {
          Get.offNamed(RouteHelper.getInitialRoute());
          Future.delayed(
            const Duration(seconds: 2),
            () => Get.dialog(
              Center(
                child: SizedBox(
                  height: 350,
                  width: 500,
                  child: OrderSuccessfulDialog(orderID: orderID),
                ),
              ),
            ),
          );
        } else {
          Get.offNamed(
            RouteHelper.getOrderSuccessRoute(
              orderID,
              contactNumber,
              createAccount: _isCreateAccount,
              guestId: userID.isNotEmpty ? userID : AuthHelper.getGuestId(),
            ),
          );
        }
      }
      clearPrevData();
      stopLoader(canUpdate: false);
      Get.find<CouponController>().removeCouponData(false);
      updateTips(
        getSharedPrefDmTipIndex().isNotEmpty
            ? int.parse(getSharedPrefDmTipIndex())
            : 0,
        notify: false,
      );
    } else {
      showCustomSnackBar(_getSanitizedErrorMessage(message));
    }
  }

  String _getSanitizedErrorMessage(String? rawMessage) {
    if (rawMessage == null || rawMessage.trim().isEmpty) {
      return 'something_went_wrong_while_processing_payment'.tr;
    }
    final lower = rawMessage.toLowerCase();
    if (lower.contains('socket') ||
        lower.contains('network') ||
        lower.contains('connection') ||
        lower.contains('internet') ||
        lower.contains('failed host lookup') ||
        lower.contains('handshake') ||
        lower.contains('unreachable')) {
      return 'no_internet_connection_description'.tr;
    }
    if (lower.contains('supplier') ||
        lower.contains('sql') ||
        lower.contains('database') ||
        lower.contains('id not returned') ||
        lower.contains('internal server') ||
        lower.contains('exception') ||
        lower.contains('failed to create')) {
      return 'something_went_wrong_while_processing_payment'.tr;
    }
    return rawMessage.tr;
  }

  bool _isPaymentVerifySuccess(dynamic body) {
    if (body == null) return false;
    if (body is! Map) return false;

    // Check direct boolean / numeric flags
    if (body['success'] == true ||
        body['success'] == 1 ||
        body['success'] == '1' ||
        body['success'] == 'true') {
      return true;
    }
    if (body['is_success'] == true ||
        body['is_success'] == 1 ||
        body['is_success'] == '1' ||
        body['is_success'] == 'true') {
      return true;
    }
    if (body['is_paid'] == true ||
        body['is_paid'] == 1 ||
        body['is_paid'] == '1' ||
        body['is_paid'] == 'true') {
      return true;
    }
    if (body['isPaid'] == true ||
        body['isPaid'] == 1 ||
        body['isPaid'] == '1' ||
        body['isPaid'] == 'true') {
      return true;
    }

    // Status checks
    final status = body['status'];
    if (status == true || status == 1 || status == '1') return true;
    if (status is String) {
      final s = status.trim().toLowerCase();
      if (s == 'success' ||
          s == 'paid' ||
          s == 'completed' ||
          s == 'true' ||
          s == '1') {
        return true;
      }
    }

    // Payment status checks
    final paymentStatus = body['payment_status'] ?? body['paymentStatus'];
    if (paymentStatus == 1 || paymentStatus == '1' || paymentStatus == true) {
      return true;
    }
    if (paymentStatus is String) {
      final ps = paymentStatus.trim().toLowerCase();
      if (ps == 'paid' || ps == 'success' || ps == 'completed' || ps == '1') {
        return true;
      }
    }

    // Check nested in 'data'
    if (body['data'] is Map) {
      if (_isPaymentVerifySuccess(body['data'])) return true;
    }

    // Fallback check on message
    final message = body['message']?.toString().toLowerCase() ?? '';
    if (message.contains('verification completed successfully') ||
        message.contains('payment completed successfully') ||
        message.contains('payment successful') ||
        message.contains('order placed successfully')) {
      return true;
    }

    return false;
  }

  void toggleExpand() {
    _isExpand = !_isExpand;
    update();
  }

  void updateTimeSlot(int index) {
    _selectedTimeSlot = index;
    update();
  }

  void updateDateSlot(int index, int? interval) {
    _selectedDateSlot = index;
    if (_allTimeSlots != null) {
      validateSlot(_allTimeSlots!, index, interval);
    }
    update();
  }

  void validateSlot(
    List<TimeSlotModel> slots,
    int dateIndex,
    int? interval, {
    bool notify = true,
  }) {
    _timeSlots = [];
    DateTime now = DateTime.now();
    if (Get.find<SplashController>()
        .configModel!
        .moduleConfig!
        .module!
        .orderPlaceToScheduleInterval!) {
      now = now.add(Duration(minutes: interval!));
    }
    int day = 0;
    if (dateIndex == 0) {
      day = DateTime.now().weekday;
    } else {
      day = DateTime.now().add(const Duration(days: 1)).weekday;
    }
    if (day == 7) {
      day = 0;
    }
    for (var slot in slots) {
      if (day == slot.day &&
          (dateIndex == 0 ? slot.endTime!.isAfter(now) : true)) {
        _timeSlots!.add(slot);
      }
    }
    if (notify) {
      update();
    }
  }

  bool _isCreateAccount = false;
  bool get isCreateAccount => _isCreateAccount;

  void toggleCreateAccount({bool willUpdate = true}) {
    _isCreateAccount = !_isCreateAccount;
    if (willUpdate) {
      update();
    }
  }

  // =========================================================================
  // 💳 ELM (DHAMEN) NATIVE FLOW
  // =========================================================================
  bool _isWaitingForDhamen = false;
  bool get isWaitingForDhamen => _isWaitingForDhamen;

  Future<void> handleNativeElmFlow(
    String orderID,
    String? contactNumber,
    String userID,
    bool fromCart, {
    String? paymentMethod,
  }) async {
    final dhamenController = Get.find<DhamenController>();
    int? customerId;
    String? guestId;

    if (AuthHelper.isLoggedIn()) {
      customerId = Get.find<ProfileController>().userInfoModel?.id;
      if (customerId == null || customerId == 0) {
        if (userID.isNotEmpty && int.tryParse(userID) != null && int.parse(userID) > 0) {
          customerId = int.parse(userID);
        }
      }
      if (customerId == null || customerId == 0) {
        await Get.find<ProfileController>().getUserInfo();
        customerId = Get.find<ProfileController>().userInfoModel?.id;
      }
      guestId = null;
    } else {
      guestId = AuthHelper.getGuestId();
      if (guestId.isEmpty && userID.isNotEmpty) {
        guestId = userID;
      }
      customerId = null;
    }

    _isLoading = true;
    update();
    try {
      // Step 1: Initiate Payment with Backend
      Response initiateResponse = await dhamenController.initiateElmPayment(
        orderId: int.parse(orderID),
        customerId: customerId,
        guestId: guestId,
      );

      if (initiateResponse.statusCode == 200 &&
          initiateResponse.body != null &&
          initiateResponse.body['success'] == true &&
          initiateResponse.body['data'] != null) {
        final data = initiateResponse.body['data'];
        final String? checkoutId = data['checkoutId']?.toString();
        final String? paymentId = data['payment_id']?.toString();
        final String? trxRef = data['trxRef']?.toString();
        final String? customerIdentifier = data['customerIdentifier']
            ?.toString();

        if (checkoutId != null && checkoutId.isNotEmpty) {
          // Step 2: Launch Native SDK (completes on SDK callback or onResume when user returns)
          _isWaitingForDhamen = true;
          _isLoading = true;
          update();
          Map<String, dynamic>? sdkResult;
          try {
            sdkResult = await dhamenController.launchDhamen(
              checkoutId: checkoutId,
              paymentMethod: paymentMethod,
            );
          } catch (e) {
            debugPrint('⚠️ [ELM] SDK Exception: $e');
          }
          _isWaitingForDhamen = false;
          _isLoading = true;
          update();

          if (fromCart) {
            Get.find<CartController>().clearCartList();
          }
          if (!GetPlatform.isAndroid) {
            HomeScreen.loadData(true);
          }

          final String sdkStatus = (sdkResult?['status'] ?? '').toString().toLowerCase();
          final bool isUserCancelled = sdkStatus == 'cancelled' ||
              (sdkResult?['code']?.toString() == 'PAYMENT_CANCELLED') ||
              (sdkResult?['message']?.toString().toLowerCase().contains('cancel') ?? false);

          // On Android, wait briefly so MainActivity resumes from PaymentActivity before opening dialog
          if (GetPlatform.isAndroid) {
            await Future.delayed(const Duration(milliseconds: 350));
            if (Get.isDialogOpen == true) {
              Get.back();
              await Future.delayed(const Duration(milliseconds: 100));
            }
          }

          // Show user-friendly Verifying Payment dialog
          if (GetPlatform.isAndroid || Get.isDialogOpen != true) {
            try {
              Get.dialog(
                PopScope(
                  canPop: false,
                  child: Builder(
                    builder: (dialogContext) => Dialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const CircularProgressIndicator(),
                            const SizedBox(height: 20),
                            Text(
                              'verifying_payment'.tr,
                              style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'please_wait_do_not_close_the_app'.tr,
                              style: robotoRegular.copyWith(
                                fontSize: Dimensions.fontSizeSmall,
                                color: Theme.of(dialogContext).disabledColor,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                barrierDismissible: false,
              );
            } catch (e) {
              debugPrint('⚠️ [ELM] Failed to open Verifying dialog: $e');
            }
          }

          if (GetPlatform.isAndroid) {
            HomeScreen.loadData(true);
          }

          Response? verifyResponse;
          bool isSuccess = false;

          if (isUserCancelled) {
            // Cancel case: 2 to 3 seconds brief wait as requested
            debugPrint('⏳ [ELM] User cancelled in SDK. Waiting 2.5 seconds before completing...');
            for (int i = 1; i <= 2; i++) {
              await Future.delayed(const Duration(seconds: 1));
              debugPrint('⏳ [ELM] Cancel delay: $i / 2 seconds...');
            }
            await Future.delayed(const Duration(milliseconds: 500));
            debugPrint('✅ [ELM] Cancel wait completed.');
            isSuccess = false;
          } else {
            // Success or Failed case: 5 seconds wait, then verify call
            debugPrint('⏳ [ELM] Starting 5 seconds countdown for Dhamen server settlement...');
            for (int i = 1; i <= 5; i++) {
              await Future.delayed(const Duration(seconds: 1));
              debugPrint('⏳ [ELM] Verification countdown: $i / 5 seconds...');
            }
            debugPrint('✅ [ELM] 5 seconds completed! Now calling verifyElmPayment...');

            try {
              verifyResponse = await dhamenController.verifyElmPayment(
                checkoutId,
                paymentId,
                trxRef,
                customerIdentifier,
              );
              isSuccess = verifyResponse.statusCode == 200 &&
                  verifyResponse.body != null &&
                  _isPaymentVerifySuccess(verifyResponse.body);
            } catch (e) {
              debugPrint('⚠️ [ELM] Verification API error: $e');
              isSuccess = false;
            }
          }

          if (Get.isDialogOpen == true) {
            Get.back();
          }

          try {
            final logSummary = StringBuffer();
            logSummary.writeln('💳 [ELM Payment] Order: #$orderID | Success: $isSuccess | Cancelled: $isUserCancelled');
            logSummary.writeln('Customer ID: ${customerId ?? "Guest ($guestId)"} | Phone: ${contactNumber ?? "N/A"}');
            logSummary.writeln('CheckoutId: $checkoutId');
            logSummary.writeln('PaymentId: $paymentId | TrxRef: $trxRef');
            logSummary.writeln('Response: ${verifyResponse?.body}');

            // Firebase Crashlytics & Analytics Logging
            FirebaseCrashlytics.instance.setCustomKey('last_order_id', orderID);
            FirebaseCrashlytics.instance.setCustomKey('customer_id', (customerId ?? guestId ?? '').toString());
            if (contactNumber != null) {
              FirebaseCrashlytics.instance.setCustomKey('phone', contactNumber);
            }
            FirebaseCrashlytics.instance.setCustomKey('last_checkout_id', checkoutId);
            FirebaseCrashlytics.instance.setCustomKey('payment_status', isSuccess ? 'success' : 'failed');
            FirebaseCrashlytics.instance.log(logSummary.toString());

            if (!isSuccess && !isUserCancelled) {
              FirebaseCrashlytics.instance.recordError(
                'ELM Payment Failed: Order #$orderID | ${verifyResponse?.body?['message'] ?? 'Not completed'}',
                StackTrace.current,
                reason: 'ELM Payment Verification Failed',
                fatal: false,
              );
            }

            FirebaseAnalytics.instance.logEvent(
              name: 'elm_payment_result',
              parameters: {
                'order_id': orderID,
                'customer_id': (customerId ?? guestId ?? '').toString(),
                'status': isSuccess ? 'success' : (isUserCancelled ? 'cancelled' : 'failed'),
                'checkout_id': checkoutId,
              },
            );
          } catch (_) {}

          if (isSuccess) {
            // ELM Payment SUCCESS: Open My Orders Screen on Running Tab with Success Message
            Get.offAll(
              () => const DashboardScreen(pageIndex: 3, orderTabIndex: 0),
            );
            stopLoader(canUpdate: false);
            Future.delayed(const Duration(milliseconds: 500), () {
              showCustomSnackBar(
                'order_placed_successfully'.tr,
                isError: false,
                getXSnackBar: true,
              );
            });
          } else {
            // ELM Payment FAILED / CANCELLED:
            Get.offAll(
              () => const DashboardScreen(pageIndex: 3, orderTabIndex: 0),
            );
            stopLoader(canUpdate: false);
            Future.delayed(const Duration(milliseconds: 500), () {
              showCustomSnackBar(
                isUserCancelled
                    ? ('payment_cancelled'.tr.isNotEmpty && 'payment_cancelled'.tr != 'payment_cancelled'
                        ? 'payment_cancelled'.tr
                        : 'Payment was cancelled')
                    : 'something_went_wrong_while_processing_payment'.tr,
                isError: true,
                getXSnackBar: true,
              );
            });
          }
        }
      } else if (initiateResponse.statusCode == 1 || initiateResponse.statusCode == 0) {
        stopLoader(canUpdate: false);
        ApiChecker.showNetworkDialog(isSlowInternet: false);
      } else {
        Get.offAll(() => const DashboardScreen(pageIndex: 3, orderTabIndex: 0));
        stopLoader(canUpdate: false);
        Future.delayed(const Duration(milliseconds: 500), () {
          showCustomSnackBar(
            _getSanitizedErrorMessage(initiateResponse.body?['message']),
            isError: true,
            getXSnackBar: true,
          );
        });
      }
    } catch (e) {
      stopLoader(canUpdate: false);
      debugPrint('🔴 [ELM] Critical Error: $e');
      final errorStr = e.toString().toLowerCase();
      if (errorStr.contains('socket') ||
          errorStr.contains('network') ||
          errorStr.contains('connection')) {
        ApiChecker.showNetworkDialog(isSlowInternet: false);
      } else {
        Get.offAll(() => const DashboardScreen(pageIndex: 3, orderTabIndex: 0));
        Future.delayed(const Duration(milliseconds: 500), () {
          showCustomSnackBar(
            'something_went_wrong_while_processing_payment'.tr,
            isError: true,
            getXSnackBar: true,
          );
        });
      }
    }
  }
}

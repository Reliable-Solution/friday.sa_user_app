import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:friday_sa/features/cart/controllers/cart_controller.dart';
import 'package:friday_sa/features/location/screens/pick_map_screen.dart';
import 'package:friday_sa/features/profile/controllers/profile_controller.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/store/controllers/store_controller.dart';
import 'package:friday_sa/features/favourite/controllers/favourite_controller.dart';
import 'package:friday_sa/common/models/module_model.dart';
import 'package:friday_sa/features/location/domain/models/prediction_model.dart';
import 'package:friday_sa/features/address/controllers/address_controller.dart';
import 'package:friday_sa/features/auth/controllers/auth_controller.dart';
import 'package:friday_sa/features/checkout/controllers/checkout_controller.dart';
import 'package:friday_sa/features/home/screens/home_screen.dart';
import 'package:friday_sa/features/location/domain/models/zone_response_model.dart';
import 'package:friday_sa/features/address/domain/models/address_model.dart';
import 'package:friday_sa/features/location/domain/services/location_service_interface.dart';
import 'package:friday_sa/features/location/widgets/module_dialog_widget.dart';
import 'package:friday_sa/features/rental_module/rental_cart_screen/controllers/taxi_cart_controller.dart';
import 'package:friday_sa/helper/address_helper.dart';
import 'package:friday_sa/helper/auth_helper.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/common/widgets/custom_loader.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';
import 'package:friday_sa/helper/string_extension.dart';
import 'package:friday_sa/helper/taxi_helper.dart';
import 'package:friday_sa/util/images.dart';

class LocationController extends GetxController implements GetxService {
  LocationController({required this.locationServiceInterface}) {
    setMarkerIcon();
  }
  final LocationServiceInterface locationServiceInterface;

  Position _position = Position(
    longitude: 0,
    latitude: 0,
    timestamp: DateTime.now(),
    accuracy: 1,
    altitude: 1,
    heading: 1,
    speed: 1,
    speedAccuracy: 1,
    altitudeAccuracy: 1,
    headingAccuracy: 1,
  );
  Position get position => _position;

  Position _pickPosition = Position(
    longitude: 0,
    latitude: 0,
    timestamp: DateTime.now(),
    accuracy: 1,
    altitude: 1,
    heading: 1,
    speed: 1,
    speedAccuracy: 1,
    altitudeAccuracy: 1,
    headingAccuracy: 1,
  );
  Position get pickPosition => _pickPosition;

  bool _loading = false;
  bool get loading => _loading;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _address = '';
  String? get address => _address;

  String? _pickAddress = '';
  String? get pickAddress => _pickAddress;

  bool _inZone = false;
  bool get inZone => _inZone;

  int _zoneID = 0;
  int get zoneID => _zoneID;

  bool _buttonDisabled = true;
  bool get buttonDisabled => _buttonDisabled;

  bool _showLocationSuggestion = true;
  bool get showLocationSuggestion => _showLocationSuggestion;

  bool _updateAddAddressData = true;
  bool _changeAddress = true;

  int _addressTypeIndex = 0;
  int get addressTypeIndex => _addressTypeIndex;

  final List<String?> _addressTypeList = ['homes', 'office', 'others'];
  List<String?> get addressTypeList => _addressTypeList;

  GoogleMapController? _mapController;
  GoogleMapController? get mapController => _mapController;

  List<PredictionModel> _predictionList = [];
  List<PredictionModel> get predictionList => _predictionList;

  void showSuggestedLocation(bool status) {
    _showLocationSuggestion = status;
  }

  void setAddressTypeIndex(int index, {bool isUpdate = true}) {
    _addressTypeIndex = index;
    if (isUpdate) {
      update();
    }
  }

  void disableButton() {
    _buttonDisabled = true;
    _inZone = true;
    update();
  }

  void setAddAddressData() {
    _position = _pickPosition;
    _address = _pickAddress;
    _updateAddAddressData = false;
    update();
  }

  void setUpdateAddress(AddressModel address) {
    _position = Position(
      latitude: double.parse(address.latitude!),
      longitude: double.parse(address.longitude!),
      timestamp: DateTime.now(),
      altitude: 1,
      heading: 1,
      speed: 1,
      speedAccuracy: 1,
      floor: 1,
      accuracy: 1,
      altitudeAccuracy: 1,
      headingAccuracy: 1,
    );
    _address = address.address;
    _addressTypeIndex = _addressTypeList.indexOf(address.addressType);
  }

  void setPickData() {
    _pickPosition = _position;
    _pickAddress = _address;
  }

  void setMapController(GoogleMapController mapController) {
    _mapController = mapController;
  }

  Future<AddressModel> getCurrentLocation(
    bool fromAddress, {
    GoogleMapController? mapController,
    LatLng? defaultLatLng,
    bool notify = true,
  }) async {
    _loading = true;
    if (notify) {
      update();
    }
    AddressModel addressModel;
    final latLong = LatLng(
      double.parse(
        Get.find<SplashController>().configModel!.defaultLocation!.lat ?? '0',
      ),
      double.parse(
        Get.find<SplashController>().configModel!.defaultLocation!.lng ?? '0',
      ),
    );
    Position myPosition = await locationServiceInterface.getPosition(
      defaultLatLng,
      latLong,
    );
    fromAddress ? _position = myPosition : _pickPosition = myPosition;

    locationServiceInterface.handleMapAnimation(mapController, myPosition);
    String addressFromGeocode = await getAddressFromGeocode(
      LatLng(myPosition.latitude, myPosition.longitude),
    );
    fromAddress
        ? _address = addressFromGeocode
        : _pickAddress = addressFromGeocode;
    ZoneResponseModel responseModel = await getZone(
      myPosition.latitude.toString(),
      myPosition.longitude.toString(),
      true,
      fromWhere: 'getCurrentLocation',
    );
    _buttonDisabled = !responseModel.isSuccess;

    addressModel = AddressModel(
      latitude: myPosition.latitude.toString(),
      longitude: myPosition.longitude.toString(),
      addressType: 'others',
      zoneId: responseModel.isSuccess ? responseModel.zoneIds[0] : 0,
      zoneIds: responseModel.zoneIds,
      address: addressFromGeocode,
      zoneData: responseModel.zoneData,
      areaIds: responseModel.areaIds,
    );
    await setMarker(LatLng(myPosition.latitude, myPosition.longitude));
    _loading = false;
    update();
    return addressModel;
  }

  Future<String> getAddressFromGeocode(LatLng latLng) async {
    return locationServiceInterface.getAddressFromGeocode(latLng);
  }

  Future<ZoneResponseModel> getZone(
    String? lat,
    String? lng,
    bool markerLoad, {
    bool updateInAddress = false,
    bool handleError = false,
    String? fromWhere,
  }) async {
    if (markerLoad) {
      _loading = true;
    } else {
      _isLoading = true;
    }
    if (!updateInAddress) {
      update();
    }
    ZoneResponseModel responseModel = await locationServiceInterface.getZone(
      lat,
      lng,
      handleError: handleError,
    );
    _inZone = responseModel.isSuccess;
    _zoneID = responseModel.zoneIds.isNotEmpty ? responseModel.zoneIds[0] : 0;
    if (updateInAddress && responseModel.isSuccess) {
      AddressModel address = AddressHelper.getUserAddressFromSharedPref()!;
      address.zoneData = responseModel.zoneData;
      AddressHelper.saveUserAddressInSharedPref(address);
    }
    if (markerLoad) {
      _loading = false;
    } else {
      _isLoading = false;
    }
    update();
    return responseModel;
  }

  Future<void> syncZoneData() async {
    bool hasInternet = await checkInternet();
    if (!hasInternet) {
      return;
    }

    ZoneResponseModel response = await getZone(
      AddressHelper.getUserAddressFromSharedPref()!.latitude,
      AddressHelper.getUserAddressFromSharedPref()!.longitude,
      false,
      updateInAddress: true,
      fromWhere: 'syncZoneData',
    );
    if (response.zoneIds.isEmpty) {
      await AddressHelper.saveUserAddressInSharedPref(AddressModel());
      Get.toNamed(RouteHelper.getAccessLocationRoute(RouteHelper.splash));
    } else {
      AddressModel address = AddressHelper.getUserAddressFromSharedPref()!;
      address.zoneId = response.zoneIds[0];
      address.zoneIds = [];
      address.zoneIds!.addAll(response.zoneIds);
      address.zoneData = [];
      address.zoneData!.addAll(response.zoneData);
      address.areaIds = [];
      address.areaIds!.addAll(response.areaIds);
      await AddressHelper.saveUserAddressInSharedPref(address);
    }
    update();
  }

  Future<void> updatePosition(
    CameraPosition? position,
    bool fromAddress,
  ) async {
    if (position == null) return;
    if (_updateAddAddressData) {
      _loading = true;
      update();

      if (fromAddress) {
        _position = Position(
          latitude: position.target.latitude,
          longitude: position.target.longitude,
          timestamp: DateTime.now(),
          heading: 1,
          accuracy: 1,
          altitude: 1,
          speedAccuracy: 1,
          speed: 1,
          altitudeAccuracy: 1,
          headingAccuracy: 1,
        );
      } else {
        _pickPosition = Position(
          latitude: position.target.latitude,
          longitude: position.target.longitude,
          timestamp: DateTime.now(),
          heading: 1,
          accuracy: 1,
          altitude: 1,
          speedAccuracy: 1,
          speed: 1,
          altitudeAccuracy: 1,
          headingAccuracy: 1,
        );
      }
      ZoneResponseModel responseModel = await getZone(
        position.target.latitude.toString(),
        position.target.longitude.toString(),
        true,
        fromWhere: 'updatePosition',
      );
      _buttonDisabled = !responseModel.isSuccess;
      if (_changeAddress) {
        String addressFromGeocode = await getAddressFromGeocode(
          LatLng(position.target.latitude, position.target.longitude),
        );
        fromAddress
            ? _address = addressFromGeocode
            : _pickAddress = addressFromGeocode;
      } else {
        _changeAddress = true;
      }

      _loading = false;
      update();
    } else {
      _updateAddAddressData = true;
    }
  }

  void saveAddressAndNavigate(
    AddressModel? address,
    bool fromSignUp,
    String? route,
    bool canRoute,
    bool isDesktop,
  ) {
    _prepareZoneData(address!, fromSignUp, route, canRoute, isDesktop);
  }

  Future<void> _prepareZoneData(
    AddressModel address,
    bool fromSignUp,
    String? route,
    bool canRoute,
    bool isDesktop,
  ) async {
    bool hasInternet = await checkInternet();
    if (!hasInternet) {
      return;
    }
    // await Get.find<SplashController>().getConfigData(source: DataSourceEnum.client);

    getZone(
      address.latitude,
      address.longitude,
      false,
      fromWhere: '_prepareZoneData',
    ).then((response) async {
      if (response.isSuccess) {
        Get.find<CartController>().getCartDataOnline();
        address.zoneId = response.zoneIds[0];
        address.zoneIds = [];
        address.zoneIds!.addAll(response.zoneIds);
        address.zoneData = [];
        address.zoneData!.addAll(response.zoneData);
        address.areaIds = [];
        address.areaIds!.addAll(response.areaIds);
        autoNavigate(address, fromSignUp, route, canRoute, isDesktop);
      } else {
        if (response.statusCode == 404) {
          Get.toNamed(RouteHelper.getPickMapRoute(route, false));
        } else {
          Get.back();
          showCustomSnackBar(response.message);
          if (route == 'splash' || route == RouteHelper.onBoarding) {
            Get.toNamed(RouteHelper.getPickMapRoute(route, false));
          }
        }
      }
    });
  }

  Future<void> autoNavigate(
    AddressModel? address,
    bool fromSignUp,
    String? route,
    bool canRoute,
    bool isDesktop,
  ) async {
    if (isDesktop &&
        Get.find<SplashController>().module ==
            null /* && Get.find<SplashController>().configModel!.module == null*/ ) {
      List<int>? zoneIds = address!.zoneIds;
      Map<String, String> header = locationServiceInterface.prepareHeader(
        zoneIds,
      );
      await Get.find<SplashController>().getModules(headers: header);
      if (Get.isDialogOpen!) {
        Get.back();
      }
      Get.dialog(
        ModuleDialogWidget(
          callback: () {
            _saveDataAndFirebaseConfig(
              address,
              fromSignUp,
              route,
              canRoute,
              isDesktop,
            );
          },
        ),
        barrierDismissible: false,
        barrierColor: Colors.black.withValues(alpha: 0.7),
      );
    } else {
      _saveDataAndFirebaseConfig(
        address!,
        fromSignUp,
        route,
        canRoute,
        isDesktop,
      );
    }
  }

  Future<void> _saveDataAndFirebaseConfig(
    AddressModel address,
    bool fromSignUp,
    String? route,
    bool canRoute,
    bool isDesktop,
  ) async {
    locationServiceInterface.configureFirebaseMessaging(address);

    await _handleTaxiModuleCart(address);

    await AddressHelper.saveUserAddressInSharedPref(address);
    showSuggestedLocation(false);
    if (AuthHelper.isLoggedIn()) {
      if (Get.find<SplashController>().module != null) {
        await Get.find<FavouriteController>().getFavouriteList();
      } else {
        Get.find<SplashController>().getConfigData();
      }
      Get.find<AuthController>().updateZone();
    }
    HomeScreen.loadData(true);
    Get.find<CheckoutController>().clearPrevData();

    if (ResponsiveHelper.isDesktop(Get.context) &&
        AuthHelper.isLoggedIn() &&
        Get.find<SplashController>().module != null) {
      if (Get.find<ProfileController>().userInfoModel == null) {
        Get.dialog(const CustomLoaderWidget(), barrierDismissible: false);
        await Get.find<ProfileController>().getUserInfo();
        Get.back();
      }
      if (!Get.find<ProfileController>()
              .userInfoModel!
              .selectedModuleForInterest!
              .contains(Get.find<SplashController>().module!.id) &&
          (Get.find<SplashController>().module!.moduleType == 'food' ||
              Get.find<SplashController>().module!.moduleType == 'grocery' ||
              Get.find<SplashController>().module!.moduleType == 'ecommerce')) {
        await Get.toNamed(RouteHelper.getInterestRoute());
      } else {
        if (Get.isDialogOpen == true) {
          Get.back();
        }
        locationServiceInterface.handleRoute(fromSignUp, route, canRoute);
      }
    } else {
      if (Get.isDialogOpen == true) {
        Get.back();
      }
      locationServiceInterface.handleRoute(fromSignUp, route, canRoute);
    }
  }

  Future<void> _handleTaxiModuleCart(AddressModel address) async {
    if (TaxiHelper.haveTaxiModule() &&
        address.zoneIds != null &&
        Get.find<TaxiCartController>().cartList.isNotEmpty) {
      List<int>? providerZones =
          Get.find<TaxiCartController>().cartList[0].provider!.pickupZoneId ??
          [];

      if (!_hasIntersection(providerZones, address.zoneIds!)) {
        showCustomSnackBar(
          'your_cart_has_been_cleared_as_the_selected_zone_does_not_support_the_previous_pickup_point'
              .tr,
          showDuration: 10,
        );
        Get.find<TaxiCartController>().clearTaxiCart();
      }
    }
  }

  bool _hasIntersection(List<int> list1, List<int> list2) {
    return list1.toSet().intersection(list2.toSet()).isNotEmpty;
  }

  Future<AddressModel> setLocation(
    String? placeID,
    String? address,
    GoogleMapController? mapController,
  ) async {
    _loading = true;
    update();

    LatLng latLng = await locationServiceInterface.getLatLng(placeID);

    _pickPosition = Position(
      latitude: latLng.latitude,
      longitude: latLng.longitude,
      timestamp: DateTime.now(),
      accuracy: 1,
      altitude: 1,
      heading: 1,
      speed: 1,
      speedAccuracy: 1,
      altitudeAccuracy: 1,
      headingAccuracy: 1,
    );

    _pickAddress = address;
    _changeAddress = false;

    if (mapController != null) {
      mapController.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: latLng, zoom: 17),
        ),
      );
    }
    _loading = false;
    update();
    return AddressModel(
      latitude: _pickPosition.latitude.toString(),
      longitude: _pickPosition.longitude.toString(),
      addressType: 'others',
      address: _pickAddress,
    );
  }

  Future<List<PredictionModel>> searchLocation(
    BuildContext context,
    String text,
  ) async {
    if (text.isNotEmpty) {
      _predictionList = await locationServiceInterface.searchLocation(text);
    } else {
      _predictionList = [];
    }
    return _predictionList;
  }

  void setPlaceMark(String address) {
    _address = address;
  }

  Future<void> checkPermission(Function onTap) async {
    locationServiceInterface.checkLocationPermission(onTap);
  }

  Future<bool> checkLocationActive() async {
    try {
      bool isActiveLocation = await Geolocator.isLocationServiceEnabled();

      if (isActiveLocation) {
        final config = Get.find<SplashController>().configModel;
        double defaultLat =
            double.tryParse(config?.defaultLocation?.lat ?? '0') ?? 0.0;
        double defaultLng =
            double.tryParse(config?.defaultLocation?.lng ?? '0') ?? 0.0;

        Position myPosition = await locationServiceInterface.getPosition(
          null,
          LatLng(defaultLat, defaultLng),
        );

        AddressModel? userAddress = AddressHelper.getUserAddressFromSharedPref();
        double? lat = double.tryParse(userAddress?.latitude ?? '');
        double? lng = double.tryParse(userAddress?.longitude ?? '');

        if (lat == null || lng == null) {
          return true;
        }

        double distance =
            Geolocator.distanceBetween(
              lat,
              lng,
              myPosition.latitude,
              myPosition.longitude,
            ) /
            1000;

        if (kDebugMode) {
          print('======== distance is : $distance');
        }
        if (distance > 1) {
          return true;
        } else {
          return false;
        }
      } else {
        return false;
      }
    } catch (_) {
      return false;
    }
  }

  Future<void> navigateToLocationScreen(
    String page, {
    bool offNamed = false,
    bool offAll = false,
  }) async {
    bool fromSignup = page == RouteHelper.signUp;
    bool fromHome = page == 'home';
    if (!fromHome && AddressHelper.getUserAddressFromSharedPref() != null) {
      Get.dialog(const CustomLoaderWidget(), barrierDismissible: false);
      autoNavigate(
        AddressHelper.getUserAddressFromSharedPref(),
        fromSignup,
        null,
        false,
        ResponsiveHelper.isDesktop(Get.context),
      );
    } else if (AuthHelper.isLoggedIn()) {
      Get.dialog(const CustomLoaderWidget(), barrierDismissible: false);
      await Get.find<AddressController>().getAddressList();
      Get.back();
      locationServiceInterface.authorizeNavigation(
        page,
        Get.find<AddressController>().addressList,
        mapController,
        offNamed: offNamed,
        offAll: offAll,
      );
    } else {
      // locationServiceInterface.defaultNavigation(page, mapController);
      if (ResponsiveHelper.isDesktop(Get.context)) {
        showGeneralDialog(
          context: Get.context!,
          pageBuilder: (_, __, ___) {
            return SizedBox(
              height: Get.context!.height * 0.75,
              width: 300,
              child: PickMapScreen(
                fromSignUp: page == RouteHelper.signUp,
                canRoute: false,
                fromAddAddress: false,
                route: null,
                googleMapController: mapController,
              ),
            );
          },
        );
      } else {
        _checkPermission(page, offNamed: offNamed, offAll: offAll);
      }
    }
  }

  Future<void> _checkPermission(
    String page, {
    bool offNamed = false,
    bool offAll = false,
  }) async {
    void navigateToLocationRoute() {
      if (offAll) {
        Get.offAllNamed(RouteHelper.getAccessLocationRoute(page));
      } else if (offNamed) {
        Get.offNamed(RouteHelper.getAccessLocationRoute(page));
      } else {
        Get.toNamed(RouteHelper.getAccessLocationRoute(page));
      }
    }

    try {
      bool hasInternet = await checkInternet();
      if (!hasInternet) {
        navigateToLocationRoute();
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        navigateToLocationRoute();
      } else {
        if (page == 'home') {
          Get.toNamed(RouteHelper.getPickMapRoute(page, false));
        } else if (await _locationCheck()) {
          try {
            AddressModel value = await getCurrentLocation(
              false,
            ).timeout(const Duration(seconds: 4));
            if (value.latitude != null &&
                value.longitude != null &&
                value.address != null &&
                value.address!.isNotEmpty) {
              _onPickAddressButtonPressed(Get.find<LocationController>(), page);
            } else {
              navigateToLocationRoute();
            }
          } catch (e) {
            debugPrint('⚠️ [LOCATION] getCurrentLocation error/timeout: $e');
            navigateToLocationRoute();
          }
        } else {
          navigateToLocationRoute();
        }
      }
    } catch (e) {
      debugPrint('⚠️ [LOCATION] _checkPermission exception: $e');
      navigateToLocationRoute();
    }
  }

  Future<bool> _locationCheck() async {
    try {
      Location location = Location();
      bool serviceEnabled = await location.serviceEnabled();
      if (!serviceEnabled) {
        serviceEnabled = await location.requestService();
      }
      return serviceEnabled;
    } catch (e) {
      debugPrint('Error checking location service: $e');
      return false;
    }
  }

  void _onPickAddressButtonPressed(
    LocationController locationController,
    String page,
  ) {
    if (locationController.pickPosition.latitude != 0 &&
        locationController.pickAddress != null &&
        locationController.pickAddress!.isNotEmpty) {
      AddressModel address = AddressModel(
        latitude: locationController.pickPosition.latitude.toString(),
        longitude: locationController.pickPosition.longitude.toString(),
        addressType: 'others',
        address: locationController.pickAddress,
      );
      locationController.saveAddressAndNavigate(
        address,
        false,
        page,
        false,
        ResponsiveHelper.isDesktop(Get.context),
      );
    } else {
      if (page == 'splash') {
        Get.offNamed(RouteHelper.getAccessLocationRoute(page));
      } else {
        showCustomSnackBar('pick_an_address'.tr);
      }
    }
  }

  Future<void> setStoreAddressToUserAddress(LatLng storeAddress) async {
    Position storePosition = Position(
      latitude: storeAddress.latitude,
      longitude: storeAddress.longitude,
      timestamp: DateTime.now(),
      accuracy: 1,
      altitude: 1,
      heading: 1,
      speed: 1,
      speedAccuracy: 1,
      altitudeAccuracy: 1,
      headingAccuracy: 1,
    );
    String addressFromGeocode = await getAddressFromGeocode(
      LatLng(storeAddress.latitude, storeAddress.longitude),
    );
    ZoneResponseModel responseModel = await getZone(
      storePosition.latitude.toString(),
      storePosition.longitude.toString(),
      true,
      fromWhere: 'setStoreAddressToUserAddress',
    );
    _buttonDisabled = !responseModel.isSuccess;
    AddressModel addressModel = AddressModel(
      latitude: storePosition.latitude.toString(),
      longitude: storePosition.longitude.toString(),
      addressType: 'others',
      zoneId: responseModel.isSuccess ? responseModel.zoneIds[0] : 0,
      zoneIds: responseModel.zoneIds,
      address: addressFromGeocode,
      zoneData: responseModel.zoneData,
      areaIds: responseModel.areaIds,
    );
    await AddressHelper.saveUserAddressInSharedPref(addressModel);

    await Get.find<SplashController>().getModules();
    List<ModuleModel>? modules = Get.find<SplashController>().moduleList;
    for (ModuleModel m in modules!) {
      if (m.id == Get.find<StoreController>().store!.moduleId) {
        Get.find<SplashController>().setModule(m);
      }
    }
  }

  Future<bool> hasInternetAccess() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        return true;
      }
    } catch (_) {
      return false;
    }
    return false;
  }

  Future<bool> checkInternet() async {
    if (kIsWeb) {
      return true;
    }
    return hasInternetAccess();
    // await Future.delayed(const Duration(milliseconds: 500));
    // final List<ConnectivityResult> connectivityResult =
    //     await Connectivity().checkConnectivity();
    // bool isConnected = connectivityResult.contains(ConnectivityResult.wifi) ||
    //     connectivityResult.contains(ConnectivityResult.mobile);
    // if (!isConnected) {
    //   Get.offAll(() => const NoInternetScreen());
    //   return false;
    // }
    // return true;
  }

  /// google map marker
  Marker? _marker;
  Marker? get marker => _marker;
  BitmapDescriptor? markerIcon;

  Future<void> setMarkerIcon() async {
    markerIcon = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(80, 80)),
      Images.pickMarkerBack,
    );
  }

  Future<void> setMarker(LatLng latLng) async {
    _marker = Marker(
      markerId: const MarkerId('current_location'),
      position: latLng,
      icon: markerIcon ?? BitmapDescriptor.defaultMarker,
    );
    update();
  }
}

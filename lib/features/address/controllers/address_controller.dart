import 'package:get/get.dart';
import 'package:friday_sa/common/models/response_model.dart';
import 'package:friday_sa/common/widgets/custom_loader.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/address/domain/models/address_model.dart';
import 'package:friday_sa/features/address/domain/services/address_service_interface.dart';
import 'package:friday_sa/features/checkout/controllers/checkout_controller.dart';
import 'package:friday_sa/features/location/controllers/location_controller.dart';
import 'package:friday_sa/features/location/domain/models/zone_response_model.dart';
import 'package:friday_sa/helper/address_helper.dart';
import 'package:friday_sa/helper/responsive_helper.dart';

import '../../../helper/route_helper.dart';

class AddressController extends GetxController implements GetxService {
  AddressController({required this.addressServiceInterface});
  final AddressServiceInterface addressServiceInterface;

  List<AddressModel>? _addressList;
  List<AddressModel>? get addressList => _addressList;

  late List<AddressModel> _allAddressList;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<ResponseModel> addAddress(
    AddressModel addressModel,
    bool fromCheckout,
    int? storeZoneId,
  ) async {
    _isLoading = true;
    update();
    ResponseModel responseModel = await addressServiceInterface.addAddress(
      addressModel,
    );
    responseModel = await _processSuccessResponse(
      responseModel,
      fromCheckout,
      storeZoneId,
    );
    _isLoading = false;
    update();
    return responseModel;
  }

  Future<ResponseModel> updateAddress(
    AddressModel addressModel,
    int? addressId,
  ) async {
    _isLoading = true;
    update();
    ResponseModel responseModel = await addressServiceInterface.updateAddress(
      addressModel,
      addressId,
    );
    if (responseModel.isSuccess) {
      getAddressList();
    }
    _isLoading = false;
    update();
    return responseModel;
  }

  Future<void> getAddressList() async {
    List<AddressModel>? addressList = await addressServiceInterface
        .getAllAddress();
    if (addressList != null) {
      _addressList = [];
      _allAddressList = [];
      _addressList!.addAll(addressList);
      _allAddressList.addAll(addressList);

      AddressModel? selectedAddress = AddressHelper.getUserAddressFromSharedPref();
      if (selectedAddress != null && selectedAddress.address != null && selectedAddress.address!.isNotEmpty) {
        bool containsSelected = _addressList!.any((element) {
          if (element.id != null && selectedAddress.id != null) {
            return element.id == selectedAddress.id;
          }
          return element.address == selectedAddress.address;
        });

        if (!containsSelected) {
          _addressList!.insert(0, selectedAddress);
        }
      }
    }
    update();
  }

  Future<ResponseModel> deleteUserAddressByID(int? id, int index) async {
    _isLoading = true;
    update();
    ResponseModel responseModel;
    if (id == null) {
      responseModel = ResponseModel(true, 'address_deleted_successfully'.tr);
    } else {
      responseModel = await addressServiceInterface.removeAddressByID(id);
    }
    if (responseModel.isSuccess) {
      AddressModel? currentAddress = AddressHelper.getUserAddressFromSharedPref();
      _addressList!.removeAt(index);
      if (currentAddress != null && (currentAddress.id == id || currentAddress.id == null)) {
        if (_addressList!.isNotEmpty) {
          AddressHelper.saveUserAddressInSharedPref(_addressList![0]);
          Get.find<LocationController>().update();
        } else {
          AddressHelper.clearAddressFromSharedPref();
          Get.offAllNamed(RouteHelper.getAccessLocationRoute(RouteHelper.address));
        }
      }
    }
    _isLoading = false;
    update();
    return responseModel;
  }

  Future<ResponseModel> _processSuccessResponse(
    ResponseModel responseModel,
    bool fromCheckout,
    int? storeZoneId,
  ) async {
    if (responseModel.isSuccess) {
      if (fromCheckout && !responseModel.zoneIds!.contains(storeZoneId)) {
        responseModel = ResponseModel(
          false,
          (Get.find<SplashController>()
                  .configModel!
                  .moduleConfig!
                  .module!
                  .showRestaurantText!
              ? 'your_selected_location_is_from_different_zone'.tr
              : 'your_selected_location_is_from_different_zone_store'.tr),
        );
      } else {
        await getAddressList();
        Get.find<CheckoutController>().setAddressIndex(1);
        responseModel = ResponseModel(true, responseModel.message);
      }
    }
    return responseModel;
  }
}

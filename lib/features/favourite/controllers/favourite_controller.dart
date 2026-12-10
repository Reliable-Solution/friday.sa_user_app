import 'package:flutter/material.dart';
import 'package:friday_sa/common/models/response_model.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/item/domain/models/item_model.dart';
import 'package:friday_sa/features/store/domain/models/store_model.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';
import 'package:get/get.dart';
import 'package:friday_sa/features/favourite/domain/services/favourite_service_interface.dart';

class FavouriteController extends GetxController implements GetxService {
  FavouriteController({required this.favouriteServiceInterface});
  final FavouriteServiceInterface favouriteServiceInterface;

  List<Item?>? _wishItemList;
  List<Item?>? get wishItemList => _wishItemList;

  List<Store?>? _wishStoreList;
  List<Store?>? get wishStoreList => _wishStoreList;

  List<int?> _wishItemIdList = [];
  List<int?> get wishItemIdList => _wishItemIdList;

  List<int?> _wishStoreIdList = [];
  List<int?> get wishStoreIdList => _wishStoreIdList;

  bool _isRemoving = false;
  bool get isRemoving => _isRemoving;

  Future<void> addToFavouriteList(
    Item? product,
    int? storeID,
    bool isStore, {
    bool getXSnackBar = false,
  }) async {
    _isRemoving = true;
    update();
    if (isStore) {
      _wishStoreList ??= [];
      if (storeID != null && !_wishStoreIdList.contains(storeID)) {
        _wishStoreIdList.add(storeID);
        _wishStoreList!.add(Store(id: storeID));
      }
    } else {
      _wishItemList ??= [];
      if (product?.id != null && !_wishItemIdList.contains(product!.id)) {
        _wishItemList!.add(product);
        _wishItemIdList.add(product!.id);
      }
    }
    ResponseModel responseModel = await favouriteServiceInterface
        .addFavouriteList(isStore ? storeID : product?.id, isStore);
    if (responseModel.isSuccess) {
      // Intentionally silent: No snackbar message on like
    } else {
      if (isStore) {
        _wishStoreIdList.removeWhere((storeId) => storeId == storeID);
        _wishStoreList?.removeWhere((store) => store?.id == storeID);
      } else {
        _wishItemIdList.removeWhere((productId) => productId == product?.id);
        _wishItemList?.removeWhere((item) => item?.id == product?.id);
      }
      showCustomSnackBar(
        responseModel.message,
        isError: true,
        getXSnackBar: getXSnackBar,
      );
    }
    _isRemoving = false;
    update();
  }

  Future<void> removeFromFavouriteList(
    int? id,
    bool isStore, {
    bool getXSnackBar = false,
  }) async {
    _isRemoving = true;
    update();

    int? storeId, itemId;
    Store? store;
    Item? item;
    if (isStore) {
      if (_wishStoreList != null) {
        int idx = _wishStoreList!.indexWhere((s) => s?.id == id);
        if (idx != -1) {
          store = _wishStoreList![idx];
        }
      }
      storeId = id;
      _wishStoreIdList.removeWhere((sId) => sId == id);
      _wishStoreList?.removeWhere((s) => s?.id == id);
    } else {
      if (_wishItemList != null) {
        int idx = _wishItemList!.indexWhere((i) => i?.id == id);
        if (idx != -1) {
          item = _wishItemList![idx];
        }
      }
      itemId = id;
      _wishItemIdList.removeWhere((pId) => pId == id);
      _wishItemList?.removeWhere((i) => i?.id == id);
    }
    ResponseModel responseModel = await favouriteServiceInterface
        .removeFavouriteList(id, isStore);
    if (responseModel.isSuccess) {
      // Intentionally silent: No snackbar message on unlike
    } else {
      showCustomSnackBar(
        responseModel.message,
        isError: true,
        getXSnackBar: getXSnackBar,
      );
      if (isStore) {
        if (storeId != null && !_wishStoreIdList.contains(storeId)) {
          _wishStoreIdList.add(storeId);
          _wishStoreList ??= [];
          _wishStoreList!.add(store ?? Store(id: storeId));
        }
      } else {
        if (itemId != null && !_wishItemIdList.contains(itemId)) {
          _wishItemIdList.add(itemId);
          _wishItemList ??= [];
          _wishItemList!.add(item ?? Item(id: itemId));
        }
      }
    }
    _isRemoving = false;
    update();
  }

  Future<void> getFavouriteList() async {
    _wishItemList = null;
    _wishStoreList = null;
    Response response = await favouriteServiceInterface.getFavouriteList();
    if (response.statusCode == 200) {
      _wishItemList = [];
      _wishStoreList = [];
      _wishStoreIdList = [];
      _wishItemIdList = [];

      if (response.body['item'] != null) {
        for (var item in response.body['item']) {
          try {
            Item i = Item.fromJson(item);
            if (!_wishItemIdList.contains(i.id)) {
              _wishItemIdList.add(i.id);
            }
            if (Get.find<SplashController>().module == null ||
                Get.find<SplashController>().module!.id == i.moduleId) {
              if (!_wishItemList!.any((element) => element?.id == i.id)) {
                _wishItemList!.add(i);
              }
            }
          } catch (e) {
            debugPrint('exception in item wishlist parse: $e');
          }
        }
      }

      if (response.body['store'] != null) {
        for (var store in response.body['store']) {
          try {
            Store s = Store.fromJson(store);
            if (!_wishStoreIdList.contains(s.id)) {
              _wishStoreIdList.add(s.id);
            }
            if (!_wishStoreList!.any((element) => element?.id == s.id)) {
              _wishStoreList!.add(s);
            }
          } catch (e) {
            debugPrint('exception in store wishlist parse: $e');
          }
        }
      }
    }
    update();
  }

  void removeFavourite() {
    _wishItemIdList = [];
    _wishStoreIdList = [];
  }
}

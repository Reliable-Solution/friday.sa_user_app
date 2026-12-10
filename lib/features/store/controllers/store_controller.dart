import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';
import 'package:friday_sa/common/enums/data_source_enum.dart';
import 'package:friday_sa/features/category/controllers/category_controller.dart';
import 'package:friday_sa/features/coupon/controllers/coupon_controller.dart';
import 'package:friday_sa/features/language/controllers/language_controller.dart';
import 'package:friday_sa/features/location/controllers/location_controller.dart';
import 'package:friday_sa/features/store/domain/models/cart_suggested_item_model.dart';
import 'package:friday_sa/features/category/domain/models/category_model.dart';
import 'package:friday_sa/features/item/domain/models/item_model.dart';
import 'package:friday_sa/features/store/domain/models/recommended_product_model.dart';
import 'package:friday_sa/features/store/domain/models/store_banner_model.dart';
import 'package:friday_sa/features/store/domain/models/store_model.dart';
import 'package:friday_sa/features/review/domain/models/review_model.dart';
import 'package:friday_sa/features/location/domain/models/zone_response_model.dart';
import 'package:friday_sa/features/checkout/controllers/checkout_controller.dart';
import 'package:friday_sa/helper/address_helper.dart';
import 'package:friday_sa/helper/date_converter.dart';
import 'package:friday_sa/helper/free_delivery_helper.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';
import 'package:friday_sa/features/home/screens/home_screen.dart';
import 'package:friday_sa/features/store/domain/services/store_service_interface.dart';

import 'package:friday_sa/helper/module_helper.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/util/app_constants.dart';

class StoreController extends GetxController implements GetxService {
  StoreController({required this.storeServiceInterface});

  final StoreServiceInterface storeServiceInterface;

  StoreModel? _storeModel;
  StoreModel? get storeModel => _storeModel;

  List<Store>? _popularStoreList;
  List<Store>? get popularStoreList => _popularStoreList;

  List<Store>? _latestStoreList;
  List<Store>? get latestStoreList => _latestStoreList;

  List<Store>? _topOfferStoreList;
  List<Store>? get topOfferStoreList => _topOfferStoreList;

  List<Store>? _featuredStoreList;
  List<Store>? get featuredStoreList => _featuredStoreList;

  List<Store>? _visitAgainStoreList;
  List<Store>? get visitAgainStoreList => _visitAgainStoreList;

  Store? _store;
  Store? get store => _store;

  final Map<int, Store> _storeDetailsMemoryCache = {};

  void _cacheStoreDetails(Store? storeDetails) {
    if (storeDetails != null && storeDetails.id != null) {
      if (_storeDetailsMemoryCache.length >= 30) {
        _storeDetailsMemoryCache.remove(_storeDetailsMemoryCache.keys.first);
      }
      _storeDetailsMemoryCache[storeDetails.id!] = storeDetails;
    }
  }

  Store? _cartStore;
  Store? get cartStore => _cartStore;

  ItemModel? _storeItemModel;
  ItemModel? get storeItemModel => _storeItemModel;

  ItemModel? _storeSearchItemModel;
  ItemModel? get storeSearchItemModel => _storeSearchItemModel;

  int _categoryIndex = -1;
  int get categoryIndex => _categoryIndex;

  int _subCategoryIndex = -1;
  int get subCategoryIndex => _subCategoryIndex;

  List<CategoryModel> get categoryList => _categoryList;
  final List<CategoryModel> _categoryList = [];

  List<CategoryModel> get subCategoryList => _subCategoryList;
  final List<CategoryModel> _subCategoryList = [];

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  String _filterType = 'all';

  String get filterType => _filterType;

  String _storeType = 'all';

  String get storeType => _storeType;

  String _storeStatus = 'all';

  String get storeStatus => _storeStatus;

  List<Store>? _cachedFilteredStoreList;
  String? _lastFilterCacheKey;

  void invalidateFilteredStoreList() {
    _cachedFilteredStoreList = null;
    _lastFilterCacheKey = null;
  }

  void setStoreStatus(String status) {
    _storeStatus = status;
    invalidateFilteredStoreList();
    update();
  }

  List<Store>? getFilteredStoreList() {
    if (_storeModel?.stores == null) return null;

    final String currentKey =
        '${_filterType}_${_storeStatus}_${_storeType}_${_storeModel!.stores!.length}_${_storeModel!.offset}';
    if (_cachedFilteredStoreList != null && _lastFilterCacheKey == currentKey) {
      return _cachedFilteredStoreList;
    }

    List<Store> list = List<Store>.from(_storeModel!.stores!);

    if (_filterType == 'take_away') {
      list = list.where((s) {
        final bool isTakeAway =
            (s.takeAway == true) &&
            s.pickupTime != null &&
            s.pickupTime!.trim().isNotEmpty &&
            s.pickupTime!.trim() != 'null';
        return isTakeAway;
      }).toList();
    } else if (_filterType == 'delivery') {
      list = list.where((s) => s.delivery == true).toList();
    }

    if (_storeStatus == 'open') {
      list = list.where((s) => isOpenNow(s)).toList();
    } else if (_storeStatus == 'closed') {
      list = list.where((s) => !isOpenNow(s)).toList();
    } else if (_storeStatus == 'free_delivery') {
      list = list.where((s) {
        if (s.freeDelivery == true) return true;
        final fdInfo = FreeDeliveryHelper.getFreeDeliveryInfo(s);
        return fdInfo.isEligible || fdInfo.text.isNotEmpty;
      }).toList();
    } else if (_storeStatus == 'nearest') {
      final userAddress = AddressHelper.getUserAddressFromSharedPref();
      final double? uLat = userAddress?.latitude != null
          ? double.tryParse(userAddress!.latitude!)
          : null;
      final double? uLng = userAddress?.longitude != null
          ? double.tryParse(userAddress!.longitude!)
          : null;

      final Map<int, num> distanceMap = {};
      for (var s in list) {
        if (s.id != null) {
          distanceMap[s.id!] = getStoreDistance(s, userLat: uLat, userLng: uLng);
        }
      }

      list.sort((a, b) {
        num distA = distanceMap[a.id] ?? getStoreDistance(a, userLat: uLat, userLng: uLng);
        num distB = distanceMap[b.id] ?? getStoreDistance(b, userLat: uLat, userLng: uLng);
        return distA.compareTo(distB);
      });
    }

    if (_storeType == 'top_rated') {
      list.sort((a, b) => (b.avgRating ?? 0).compareTo(a.avgRating ?? 0));
    }

    _lastFilterCacheKey = currentKey;
    _cachedFilteredStoreList = list;
    return _cachedFilteredStoreList;
  }

  num getStoreDistance(Store store, {double? userLat, double? userLng}) {
    num rawDist = (store.distance != null && store.distance! > 0)
        ? (store.distance! > 100 ? store.distance! / 1000 : store.distance!)
        : 0;
    if (rawDist == 0 && store.latitude != null && store.longitude != null) {
      try {
        double? uLat = userLat;
        double? uLng = userLng;
        if (uLat == null || uLng == null) {
          final userAddress = AddressHelper.getUserAddressFromSharedPref();
          uLat = userAddress?.latitude != null
              ? double.tryParse(userAddress!.latitude!)
              : null;
          uLng = userAddress?.longitude != null
              ? double.tryParse(userAddress!.longitude!)
              : null;
        }
        if (uLat != null && uLng != null) {
          final sLat = double.tryParse(store.latitude!);
          final sLng = double.tryParse(store.longitude!);
          if (sLat != null && sLng != null) {
            rawDist =
                Geolocator.distanceBetween(
                  sLat,
                  sLng,
                  uLat,
                  uLng,
                ) /
                1000;
          }
        }
      } catch (_) {}
    }
    return rawDist == 0 ? 999999 : rawDist;
  }

  bool get showClosedOnly => _storeStatus == 'closed';

  void setShowClosedOnly(bool value) {
    _storeStatus = value ? 'closed' : 'all';
    invalidateFilteredStoreList();
    update();
  }

  List<ReviewModel>? _storeReviewList;

  List<ReviewModel>? get storeReviewList => _storeReviewList;

  String _type = 'all';

  String get type => _type;

  String _searchType = 'all';

  String get searchType => _searchType;

  String _searchText = '';
  final ScrollController _subCatScrollController = ScrollController();
  ScrollController get subCatScrollController => _subCatScrollController;
  ScrollController? mainScrollController;

  String get searchText => _searchText;

  bool _currentState = true;

  bool get currentState => _currentState;

  bool _showFavButton = true;

  bool get showFavButton => _showFavButton;

  List<XFile> _pickedPrescriptions = [];

  List<XFile> get pickedPrescriptions => _pickedPrescriptions;

  RecommendedItemModel? _recommendedItemModel;

  RecommendedItemModel? get recommendedItemModel => _recommendedItemModel;

  CartSuggestItemModel? _cartSuggestItemModel;

  CartSuggestItemModel? get cartSuggestItemModel => _cartSuggestItemModel;

  bool _isSearching = false;

  bool get isSearching => _isSearching;

  List<StoreBannerModel>? _storeBanners;

  List<StoreBannerModel>? get storeBanners => _storeBanners;

  List<Store>? _recommendedStoreList;

  List<Store>? get recommendedStoreList => _recommendedStoreList;

  String _topOfferFilter = '';

  String get topOfferFilter => _topOfferFilter;

  String _topOfferSort = '';

  String get topOfferSort => _topOfferSort;

  num getRestaurantDistance(LatLng storeLatLng) {
    num distance = 0;
    try {
      final userAddress = AddressHelper.getUserAddressFromSharedPref();
      if (userAddress?.latitude != null && userAddress?.longitude != null) {
        distance =
            Geolocator.distanceBetween(
              storeLatLng.latitude,
              storeLatLng.longitude,
              double.parse(userAddress!.latitude!),
              double.parse(userAddress.longitude!),
            ) /
            1000;
      }
    } catch (e) {
      debugPrint('Distance calculation error: $e');
    }
    return distance;
  }

  String filteringUrl(String slug) {
    return storeServiceInterface.filterRestaurantLinkUrl(slug, _store!);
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

  void changeFavVisibility() {
    _showFavButton = !_showFavButton;
    update();
  }

  void hideAnimation() {
    _currentState = false;
  }

  void showButtonAnimation() {
    Future.delayed(const Duration(seconds: 3), () {
      _currentState = true;
      update();
    });
  }

  Future<void> getRestaurantRecommendedItemList(
    int? storeId,
    bool reload,
  ) async {
    if (reload) {
      _storeModel = null;
      update();
    }
    RecommendedItemModel? recommendedItemModel = await storeServiceInterface
        .getStoreRecommendedItemList(storeId);
    if (recommendedItemModel != null) {
      _recommendedItemModel = recommendedItemModel;
    }
    update();
  }

  Future<void> getCartStoreSuggestedItemList(int? storeId) async {
    CartSuggestItemModel? cartSuggestItemModel = await storeServiceInterface
        .getCartStoreSuggestedItemList(
          storeId,
          Get.find<LocalizationController>().locale.languageCode,
          ModuleHelper.getModule(),
          ModuleHelper.getCacheModule()?.id,
          ModuleHelper.getModule()?.id,
        );
    if (cartSuggestItemModel != null) {
      _cartSuggestItemModel = cartSuggestItemModel;
    }
    update();
  }

  Future<void> getStoreBannerList(int? storeId) async {
    List<StoreBannerModel>? storeBanners = await storeServiceInterface
        .getStoreBannerList(storeId);
    if (storeBanners != null) {
      _storeBanners = [];
      _storeBanners!.addAll(storeBanners);
    }
    update();
  }

  Future<void> getStoreList(
    int offset,
    bool reload, {
    DataSourceEnum source = DataSourceEnum.local,
  }) async {
    if (reload) {
      _storeModel = null;
      FreeDeliveryHelper.clearExtraChargeCache();
      update();
    }
    StoreModel? storeModel;
    if (source == DataSourceEnum.local && offset == 1) {
      storeModel = await storeServiceInterface.getStoreList(
        offset,
        _filterType,
        _storeType,
        source: DataSourceEnum.local,
      );
      if (storeModel != null &&
          storeModel.stores != null &&
          storeModel.stores!.isNotEmpty) {
        _prepareStoreModel(storeModel, offset);
      }
      getStoreList(offset, false, source: DataSourceEnum.client);
    } else {
      storeModel = await storeServiceInterface.getStoreList(
        offset,
        _filterType,
        _storeType,
        source: DataSourceEnum.client,
      );
      _prepareStoreModel(storeModel, offset);
    }
  }

  _prepareStoreModel(StoreModel? storeModel, int offset) {
    if (storeModel != null) {
      if (offset == 1 || _storeModel == null) {
        _storeModel = storeModel;
      } else {
        _storeModel!.totalSize = storeModel.totalSize;
        _storeModel!.offset = storeModel.offset;
        _storeModel!.stores ??= [];
        if (storeModel.stores != null) {
          _storeModel!.stores!.addAll(storeModel.stores!);
        }
      }
      invalidateFilteredStoreList();
      update();
    }
  }

  void setFilterType(String type) {
    _filterType = type;
    invalidateFilteredStoreList();
    update();
    getStoreList(1, false);
  }

  void setStoreType(String type) {
    _storeType = type;
    invalidateFilteredStoreList();
    update();
    getStoreList(1, false);
  }

  void resetStoreData() {
    _filterType = 'all';
    _storeType = 'all';
    _storeStatus = 'all';
    invalidateFilteredStoreList();
  }

  Future<void> getPopularStoreList(
    bool reload,
    String type,
    bool notify, {
    DataSourceEnum dataSource = DataSourceEnum.local,
    bool fromRecall = false,
  }) async {
    _type = type;
    if (reload) {
      _popularStoreList = null;
    }
    if (notify) {
      update();
    }
    if (_popularStoreList == null || reload || fromRecall) {
      List<Store>? popularStoreList;
      if (dataSource == DataSourceEnum.local) {
        popularStoreList = await storeServiceInterface.getPopularStoreList(
          type,
          source: DataSourceEnum.local,
        );
        if (popularStoreList != null) {
          _popularStoreList = [];
          _popularStoreList!.addAll(popularStoreList);
        }
        update();
        getPopularStoreList(
          false,
          type,
          notify,
          dataSource: DataSourceEnum.client,
          fromRecall: true,
        );
      } else {
        popularStoreList = await storeServiceInterface.getPopularStoreList(
          type,
          source: DataSourceEnum.client,
        );
        if (popularStoreList != null) {
          _popularStoreList = [];
          _popularStoreList!.addAll(popularStoreList);
        }
        update();
      }
    }
  }

  Future<void> getLatestStoreList(
    bool reload,
    String type,
    bool notify, {
    DataSourceEnum dataSource = DataSourceEnum.local,
    bool fromRecall = false,
  }) async {
    _type = type;
    if (reload) {
      _latestStoreList = null;
    }
    if (notify) {
      update();
    }
    if (_latestStoreList == null || reload || fromRecall) {
      List<Store>? latestStoreList;
      if (dataSource == DataSourceEnum.local) {
        latestStoreList = await storeServiceInterface.getLatestStoreList(
          type,
          source: DataSourceEnum.local,
        );
        if (latestStoreList != null) {
          _latestStoreList = [];
          _latestStoreList!.addAll(latestStoreList);
        }
        update();
        getLatestStoreList(
          false,
          type,
          notify,
          fromRecall: true,
          dataSource: DataSourceEnum.client,
        );
      } else {
        latestStoreList = await storeServiceInterface.getLatestStoreList(
          type,
          source: DataSourceEnum.client,
        );
        if (latestStoreList != null) {
          _latestStoreList = [];
          _latestStoreList!.addAll(latestStoreList);
        }
        update();
      }
    }
  }

  Future<void> getTopOfferStoreList(
    bool reload,
    bool notify, {
    DataSourceEnum dataSource = DataSourceEnum.local,
    bool fromRecall = false,
  }) async {
    if (reload) {
      _topOfferStoreList = null;
    }
    if (notify) {
      update();
    }
    if (_topOfferStoreList == null || reload || fromRecall) {
      List<Store>? latestStoreList;
      if (dataSource == DataSourceEnum.local) {
        latestStoreList = await storeServiceInterface.getTopOfferStoreList(
          source: DataSourceEnum.local,
          filterBy: _topOfferFilter,
          sortBy: _topOfferSort,
        );
        if (latestStoreList != null) {
          _topOfferStoreList = [];
          _topOfferStoreList!.addAll(latestStoreList);
        }
        update();
        getTopOfferStoreList(
          false,
          notify,
          dataSource: DataSourceEnum.client,
          fromRecall: true,
        );
      } else {
        latestStoreList = await storeServiceInterface.getTopOfferStoreList(
          source: DataSourceEnum.client,
          filterBy: _topOfferFilter,
          sortBy: _topOfferSort,
        );
        if (latestStoreList != null) {
          _topOfferStoreList = [];
          _topOfferStoreList!.addAll(latestStoreList);
        }
        update();
      }
    }
  }

  void setTopOfferFilter(String type) {
    _topOfferFilter = type;
    getTopOfferStoreList(true, false);
  }

  void setTopOfferSort(String sort) {
    _topOfferSort = sort;
    getTopOfferStoreList(true, false);
  }

  Future<void> getFeaturedStoreList({
    DataSourceEnum dataSource = DataSourceEnum.local,
  }) async {
    List<Store>? stores;
    if (dataSource == DataSourceEnum.local) {
      stores = await storeServiceInterface.getFeaturedStoreList(
        source: dataSource,
      );
      _prepareFeaturedStore(stores);
      getFeaturedStoreList(dataSource: DataSourceEnum.client);
    } else {
      stores = await storeServiceInterface.getFeaturedStoreList(
        source: dataSource,
      );
      _prepareFeaturedStore(stores);
    }
  }

  _prepareFeaturedStore(List<Store>? stores) {
    if (stores != null) {
      _featuredStoreList = [];
      List<Modules> moduleList = [];
      moduleList.addAll(storeServiceInterface.moduleList());
      for (Store store in stores) {
        for (var module in moduleList) {
          if (module.id == store.moduleId) {
            if (module.pivot!.zoneId == store.zoneId) {
              _featuredStoreList!.add(store);
            }
          }
        }
      }
    }
    update();
  }

  Future<void> getVisitAgainStoreList({
    bool fromModule = false,
    DataSourceEnum dataSource = DataSourceEnum.local,
    bool fromRecall = false,
  }) async {
    if (fromModule && !fromRecall) {
      _visitAgainStoreList = null;
    }
    List<Store>? stores;
    if (dataSource == DataSourceEnum.local) {
      stores = await storeServiceInterface.getVisitAgainStoreList(
        source: DataSourceEnum.local,
      );
      _prepareVisitAgainStore(stores);
      getVisitAgainStoreList(
        dataSource: DataSourceEnum.client,
        fromRecall: true,
      );
    } else {
      stores = await storeServiceInterface.getVisitAgainStoreList(
        source: DataSourceEnum.client,
      );
      _prepareVisitAgainStore(stores);
    }
  }

  _prepareVisitAgainStore(List<Store>? stores) {
    if (stores != null) {
      _visitAgainStoreList = [];
      List<Modules> moduleList = [];
      moduleList.addAll(storeServiceInterface.moduleList());
      for (var store in stores) {
        for (var module in moduleList) {
          if (module.id == store.moduleId) {
            if (module.pivot!.zoneId == store.zoneId) {
              _visitAgainStoreList!.add(store);
            }
          }
        }
      }
    }
    update();
  }

  void setCategoryList() {
    if (_store != null) {
      CategoryModel? findById(List<CategoryModel> list, int id) {
        for (var category in list) {
          if (category.id == id) {
            return category;
          }
        }
        return null;
      }

      final storeCats = _store!.categories ?? [];
      final controllerCats = Get.find<CategoryController>().storeCategoryList;
      final newList = <CategoryModel>[];

      if (_store!.categoryIds != null && _store!.categoryIds!.isNotEmpty) {
        final addedIds = <int>{};
        for (var id in _store!.categoryIds!) {
          if (!addedIds.contains(id)) {
            var category =
                findById(storeCats, id) ?? findById(controllerCats, id);
            if (category != null) {
              newList.add(category);
              addedIds.add(id);
            }
          }
        }
      } else if (storeCats.isNotEmpty) {
        newList.addAll(storeCats);
      } else if (controllerCats.isNotEmpty) {
        final addedIds = <int>{};
        for (var category in controllerCats) {
          if (category.id != null && !addedIds.contains(category.id)) {
            newList.add(category);
            addedIds.add(category.id!);
          }
        }
      }

      _categoryList.clear();
      _categoryList.addAll(newList);

      if (_categoryList.isNotEmpty) {
        if (_categoryIndex < 0 || _categoryIndex >= _categoryList.length) {
          _categoryIndex = 0;
        }
        if (_subCategoryList.isEmpty &&
            _categoryList[_categoryIndex].childes != null &&
            _categoryList[_categoryIndex].childes!.isNotEmpty) {
          _subCategoryList.addAll(_categoryList[_categoryIndex].childes!);
        }
      } else {
        _categoryIndex = 0;
        _subCategoryList.clear();
      }
    }
  }

  Future<void> initCheckoutData(int? storeId) async {
    Get.find<CouponController>().removeCouponData(false);
    Get.find<CheckoutController>().clearPrevData();
    await Get.find<StoreController>().getStoreDetails(
      Store(id: storeId),
      false,
    );
    Get.find<CheckoutController>().initializeTimeSlot(_store!);
  }

  Future<Store?> getStoreDetails(
    Store store,
    bool fromModule, {
    bool fromCart = false,
    String slug = '',
  }) async {
    if (fromCart) {
      if (_cartStore == null || _cartStore!.id != store.id) {
        _cartStore = null;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          update();
        });
      }
      if (store.name != null) {
        _cartStore = store;
      } else {
        _isLoading = true;
        if (_cartStore == null || _cartStore!.id != store.id) {
          _cartStore = null;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            update();
          });
        }
        Store? storeDetails = await storeServiceInterface.getStoreDetails(
          store.id.toString(),
          fromCart,
          slug,
          Get.find<LocalizationController>().locale.languageCode,
          ModuleHelper.getModule(),
          ModuleHelper.getCacheModule()?.id,
          ModuleHelper.getModule()?.id,
        );
        log(
          "===>>>> storeDetails api called (fromCart) === ${storeDetails?.toJson()}",
        );
        if (storeDetails != null) {
          if (store.distance != null && store.distance! > 0) {
            storeDetails.distance = store.distance;
          }
          if (store.selfDeliverySystem != null) {
            storeDetails.selfDeliverySystem = store.selfDeliverySystem;
          }
          if (store.deliveryCharges != null) {
            storeDetails.deliveryCharges = store.deliveryCharges;
          }
          if (store.freeDelivery != null) {
            storeDetails.freeDelivery = store.freeDelivery;
          }
          if (store.minimumShippingCharge != null &&
              store.minimumShippingCharge! > 0) {
            storeDetails.minimumShippingCharge = store.minimumShippingCharge;
          }
          if (store.maximumShippingCharge != null &&
              store.maximumShippingCharge! > 0) {
            storeDetails.maximumShippingCharge = store.maximumShippingCharge;
          }
          if (store.perKmShippingCharge != null &&
              store.perKmShippingCharge! > 0) {
            storeDetails.perKmShippingCharge = store.perKmShippingCharge;
          }
          if (store.zoneId != null) {
            storeDetails.zoneId = store.zoneId;
          }
          if (store.moduleId != null) {
            storeDetails.moduleId = store.moduleId;
          }
          _cartStore = storeDetails;
          _cacheStoreDetails(storeDetails);
          Get.find<CheckoutController>().initializeTimeSlot(_cartStore!);
        }
        Get.find<CheckoutController>().setOrderType(
          _cartStore != null
              ? _cartStore!.delivery!
                    ? 'delivery'
                    : 'take_away'
              : 'delivery',
          notify: false,
        );
        _isLoading = false;
        if (!fromCart || _store == null) {
          update();
        }
      }
      return _cartStore;
    }

    if (!fromCart) {
      if (_store == null || _store!.id != store.id) {
        if (store.id != null && _storeDetailsMemoryCache.containsKey(store.id)) {
          _store = _storeDetailsMemoryCache[store.id];
          _isLoading = false;
        } else {
          _store = null;
          _isLoading = true;
        }
        _storeItemModel = null;
        _recommendedItemModel = null;
        _categoryIndex = 0;
        _subCategoryIndex = 0;
        _categoryList.clear();
        _subCategoryList.clear();
      }
      if (store.name != null && _store == null) {
        _store = store;
        _isLoading = false;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          update();
        });
      } else if (_store == null) {
        _isLoading = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          update();
        });
      }
      try {
        Store? storeDetails = await storeServiceInterface.getStoreDetails(
          store.id.toString(),
          fromCart,
          slug,
          Get.find<LocalizationController>().locale.languageCode,
          ModuleHelper.getModule(),
          ModuleHelper.getCacheModule()?.id,
          ModuleHelper.getModule()?.id,
        );
        if (storeDetails != null) {
          if (store.distance != null && store.distance! > 0) {
            storeDetails.distance = store.distance;
          }
          if (store.selfDeliverySystem != null) {
            storeDetails.selfDeliverySystem = store.selfDeliverySystem;
          }
          if (store.deliveryCharges != null) {
            storeDetails.deliveryCharges = store.deliveryCharges;
          }
          if (store.freeDelivery != null) {
            storeDetails.freeDelivery = store.freeDelivery;
          }
          if (store.minimumShippingCharge != null &&
              store.minimumShippingCharge! > 0) {
            storeDetails.minimumShippingCharge = store.minimumShippingCharge;
          }
          if (store.maximumShippingCharge != null &&
              store.maximumShippingCharge! > 0) {
            storeDetails.maximumShippingCharge = store.maximumShippingCharge;
          }
          if (store.perKmShippingCharge != null &&
              store.perKmShippingCharge! > 0) {
            storeDetails.perKmShippingCharge = store.perKmShippingCharge;
          }
          if (store.zoneId != null) {
            storeDetails.zoneId = store.zoneId;
          }
          if (store.moduleId != null) {
            storeDetails.moduleId = store.moduleId;
          }
          _store = storeDetails;
          _cacheStoreDetails(storeDetails);
          setCategoryList();
          Get.find<CheckoutController>().initializeTimeSlot(_store!);
          if (!fromCart && slug.isEmpty) {
            final userAddress = AddressHelper.getUserAddressFromSharedPref();
            if (userAddress?.latitude != null &&
                userAddress?.longitude != null &&
                _store?.latitude != null &&
                _store?.longitude != null) {
              Get.find<CheckoutController>().getDistanceInKM(
                LatLng(
                  double.parse(userAddress!.latitude!),
                  double.parse(userAddress.longitude!),
                ),
                LatLng(
                  double.parse(_store!.latitude!),
                  double.parse(_store!.longitude!),
                ),
              );
            }
          }
          if (slug.isNotEmpty) {
            await Get.find<LocationController>().setStoreAddressToUserAddress(
              LatLng(
                double.parse(_store!.latitude!),
                double.parse(_store!.longitude!),
              ),
            );
          }
          Get.find<CheckoutController>().clearPrevData();
        }
        Get.find<CheckoutController>().setOrderType(
          _store != null
              ? (_store!.delivery ?? true)
                    ? 'delivery'
                    : 'take_away'
              : 'delivery',
          notify: false,
        );
      } finally {
        _isLoading = false;
        update();
      }
    }
    return _store;
  }

  Future<void> getRecommendedStoreList({
    DataSourceEnum dataSource = DataSourceEnum.local,
    bool fromRecall = false,
  }) async {
    if (!fromRecall && _recommendedStoreList == null) {
      _recommendedStoreList = null;
    }
    List<Store>? recommendedStoreList;
    if (dataSource == DataSourceEnum.local) {
      recommendedStoreList = await storeServiceInterface
          .getRecommendedStoreList(source: DataSourceEnum.local);
      _prepareRecommendedStores(recommendedStoreList);
      getRecommendedStoreList(
        dataSource: DataSourceEnum.client,
        fromRecall: true,
      );
    } else {
      recommendedStoreList = await storeServiceInterface
          .getRecommendedStoreList(source: DataSourceEnum.client);
      _prepareRecommendedStores(recommendedStoreList);
    }
  }

  _prepareRecommendedStores(List<Store>? recommendedStoreList) {
    if (recommendedStoreList != null) {
      _recommendedStoreList = [];
      _recommendedStoreList!.addAll(recommendedStoreList);
    }
    update();
  }

  int _categoryRequestId = 0;
  int _itemRequestId = 0;
  int _searchItemRequestId = 0;

  Future<void> getStoreItemList(
    int? storeID,
    int offset,
    String type,
    bool notify,
  ) async {
    final int currentItemToken = ++_itemRequestId;

    if (offset == 1 || _storeItemModel == null) {
      _type = type;
      _storeItemModel = null;
      if (notify) {
        update();
      }
    }

    final catId =
        (_categoryList.isNotEmpty &&
            _categoryIndex != -1 &&
            _categoryIndex < _categoryList.length)
        ? (_subCategoryIndex != -1 &&
                  _subCategoryList.isNotEmpty &&
                  _subCategoryIndex < _subCategoryList.length)
              ? (_subCategoryList[_subCategoryIndex].id ?? 0)
              : (_categoryList[_categoryIndex].id ?? 0)
        : 0;

    if (!(_categoryList.isNotEmpty && catId == 0)) {
      ItemModel? storeItemModel = await storeServiceInterface.getStoreItemList(
        storeID,
        offset,
        catId,
        type,
      );

      if (currentItemToken != _itemRequestId) {
        return;
      }

      if (storeItemModel != null) {
        if (offset == 1 || _storeItemModel == null) {
          _storeItemModel = storeItemModel;
          Future.delayed(const Duration(milliseconds: 600), () {
            HomeScreen.loadData(false);
          });
        } else {
          if (storeItemModel.items != null) {
            _storeItemModel!.items ??= [];
            _storeItemModel!.items!.addAll(storeItemModel.items!);
          }
          _storeItemModel!.totalSize = storeItemModel.totalSize;
          _storeItemModel!.offset = storeItemModel.offset;
        }
      }
    } else {
      if (currentItemToken != _itemRequestId) {
        return;
      }
      _storeItemModel ??= ItemModel(items: [], totalSize: 0, offset: 1);
      _storeItemModel?.items?.clear();
    }
    update();
  }

  Future<void> getStoreSearchItemList(
    String searchText,
    String? storeID,
    int offset,
    String type, {
    int? categoryID,
  }) async {
    final int currentSearchToken = ++_searchItemRequestId;

    if (searchText.trim().isEmpty) {
      if (offset == 1) {
        showCustomSnackBar('write_item_name'.tr);
      }
      return;
    }
    _isSearching = true;
    _searchText = searchText;
    _type = type;
    if (offset == 1 || _storeSearchItemModel == null) {
      _searchType = type;
      _storeSearchItemModel = null;
      update();
    }
    int effectiveCategoryId =
        categoryID ??
        ((_categoryList.isNotEmpty &&
                _categoryIndex != -1 &&
                _categoryIndex < _categoryList.length)
            ? (_subCategoryIndex != -1 &&
                      _subCategoryList.isNotEmpty &&
                      _subCategoryIndex < _subCategoryList.length)
                  ? (_subCategoryList[_subCategoryIndex].id ?? 0)
                  : (_categoryList[_categoryIndex].id ?? 0)
            : 0);

    ItemModel? storeSearchItemModel = await storeServiceInterface
        .getStoreSearchItemList(
          searchText,
          storeID,
          offset,
          type,
          effectiveCategoryId,
        );

    if (currentSearchToken != _searchItemRequestId) {
      return;
    }

    if (storeSearchItemModel != null) {
      if (offset == 1) {
        _storeSearchItemModel = storeSearchItemModel;
      } else {
        _storeSearchItemModel!.items!.addAll(storeSearchItemModel.items!);
        _storeSearchItemModel!.totalSize = storeSearchItemModel.totalSize;
        _storeSearchItemModel!.offset = storeSearchItemModel.offset;
      }
    }
    update();
  }

  void changeSearchStatus({bool isUpdate = true}) {
    _isSearching = !_isSearching;
    if (isUpdate) {
      update();
    }
  }

  void initSearchData() {
    _storeSearchItemModel = ItemModel(items: []);
    _searchText = '';
  }

  void setSubCategoryIndex(int index, {bool itemSearching = false}) {
    _subCategoryIndex = index;
    if (itemSearching) {
      _storeSearchItemModel = null;
      getStoreSearchItemList(_searchText, _store!.id.toString(), 1, type);
    } else {
      _storeItemModel = null;
      getStoreItemList(_store!.id, 1, Get.find<StoreController>().type, false);
    }
    update();
    if (mainScrollController != null && mainScrollController!.hasClients) {
      double targetOffset = 300;
      if (mainScrollController!.offset > targetOffset) {
        mainScrollController!.animateTo(
          targetOffset,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    }
  }

  bool isSubCatLoad = false;

  void setCategoryIndex(
    int index, {
    bool itemSearching = false,
    bool animate = true,
  }) {
    if (_categoryList.isNotEmpty &&
        index >= 0 &&
        index < _categoryList.length) {
      _categoryIndex = index;
      _subCategoryList.clear();
      _subCategoryIndex = 0;

      final int targetIndex = index;
      final int catId = _categoryList[targetIndex].id ?? 0;
      final int currentCategoryToken = ++_categoryRequestId;

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_subCatScrollController.hasClients) {
          _subCatScrollController.jumpTo(0);
        }
      });
      if (animate &&
          mainScrollController != null &&
          mainScrollController!.hasClients) {
        double targetOffset = 300;
        if (mainScrollController!.offset > targetOffset) {
          mainScrollController!.animateTo(
            targetOffset,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
      }

      // 1. Fetch / Sync SubCategories
      if (_categoryList[targetIndex].childes != null &&
          _categoryList[targetIndex].childes!.isNotEmpty) {
        isSubCatLoad = false;
        _subCategoryList.clear();
        _subCategoryList.addAll(_categoryList[targetIndex].childes!);

        // Fetch Store Items with the selected subcategory (or category)
        if (itemSearching) {
          _storeSearchItemModel = null;
          getStoreSearchItemList(_searchText, _store!.id.toString(), 1, type);
        } else {
          _storeItemModel = null;
          getStoreItemList(
            _store!.id,
            1,
            Get.find<StoreController>().type,
            false,
          );
        }
      } else {
        isSubCatLoad = true;
        _storeItemModel = null;
        update();
        Get.find<CategoryController>()
            .getSubCategoryList(
              catId.toString(),
              storeId: _store?.id?.toString(),
              loadCategoryItems: false,
            )
            .then((value) {
              if (value != null &&
                  value.isNotEmpty &&
                  targetIndex < _categoryList.length) {
                _categoryList[targetIndex].childes = value;
              }

              if (currentCategoryToken != _categoryRequestId ||
                  _categoryIndex != targetIndex) {
                return;
              }

              isSubCatLoad = false;
              _subCategoryList.clear();
              if (value != null && value.isNotEmpty) {
                _subCategoryList.addAll(value);
              }
              if (itemSearching) {
                _storeSearchItemModel = null;
                getStoreSearchItemList(
                  _searchText,
                  _store!.id.toString(),
                  1,
                  type,
                );
              } else {
                _storeItemModel = null;
                getStoreItemList(
                  _store!.id,
                  1,
                  Get.find<StoreController>().type,
                  false,
                );
              }
              update();
            });
      }
      update();
    }
  }

  bool isStoreClosed(bool today, bool active, List<Schedules>? schedules) {
    if (!active) {
      return true;
    }
    DateTime date = DateTime.now();
    if (!today) {
      date = date.add(const Duration(days: 1));
    }
    int weekday = date.weekday;
    if (weekday == 7) {
      weekday = 0;
    }
    for (int index = 0; index < schedules!.length; index++) {
      if (weekday == schedules[index].day) {
        return false;
      }
    }
    return true;
  }

  bool isStoreOpenNow(bool active, List<Schedules>? schedules) {
    if (isStoreClosed(true, active, schedules)) {
      return false;
    }
    int weekday = DateTime.now().weekday;
    if (weekday == 7) {
      weekday = 0;
    }
    for (int index = 0; index < schedules!.length; index++) {
      if (weekday == schedules[index].day &&
          DateConverter.isAvailable(
            schedules[index].openingTime,
            schedules[index].closingTime,
          )) {
        return true;
      }
    }
    return false;
  }

  bool isOpenNow(Store store) {
    final bool isStoreActive = store.active == true;
    if (store.open != 1 || !isStoreActive) {
      return false;
    }
    if (store.schedules != null && store.schedules!.isNotEmpty) {
      return isStoreOpenNow(isStoreActive, store.schedules);
    }
    return true;
  }

  num? getDiscount(Store store) =>
      store.discount != null ? store.discount!.discount : 0;

  String? getDiscountType(Store store) =>
      store.discount != null ? store.discount!.discountType : 'percent';

  void shareStore() {
    if (ResponsiveHelper.isDesktop(Get.context)) {
      String shareUrl =
          '${AppConstants.webHostedUrl}${filteringUrl(store!.slug ?? '')}';

      Clipboard.setData(ClipboardData(text: shareUrl));
      showCustomSnackBar('store_url_copied'.tr, isError: false);
    } else {
      String shareUrl =
          '${AppConstants.webHostedUrl}${filteringUrl(store!.slug ?? '')}';
      Share.share(shareUrl);
    }
  }

  Future<void> getStoreData(int? storeId, bool fromModule, String slug) async {
    if (isSearching) {
      changeSearchStatus(isUpdate: false);
    }

    hideAnimation();
    Store? storeDetails = await getStoreDetails(
      Store(id: storeId),
      fromModule,
      slug: slug,
    );

    if (storeDetails != null) {
      showButtonAnimation();
      if (mainScrollController != null) {
        Get.find<CategoryController>().mainScrollController =
            mainScrollController;
      }
      await Get.find<CategoryController>().getStoreCategoryList(
        true,
        storeId: storeId!.toString(),
      );
      setCategoryList();
      setCategoryIndex(0, animate: false);
      if (categoryList.isEmpty) {
        getStoreItemList(storeId, 1, 'all', false);
      }
    }

    getStoreBannerList(storeId ?? store?.id);
    getRestaurantRecommendedItemList(storeId ?? store?.id, false);
    update();
  }

  void clearStoreDetailData({Store? newStore}) {
    _categoryRequestId++;
    _itemRequestId++;
    _searchItemRequestId++;
    if (newStore?.id != null && _storeDetailsMemoryCache.containsKey(newStore!.id)) {
      _store = _storeDetailsMemoryCache[newStore.id];
      _isLoading = false;
    } else {
      _store = newStore;
      _isLoading = newStore?.name == null;
    }
    _storeItemModel = null;
    _recommendedItemModel = null;
    _storeBanners = null;
    _storeSearchItemModel = null;
    _categoryIndex = 0;
    _subCategoryIndex = 0;
    _categoryList.clear();
    _subCategoryList.clear();
    _isSearching = false;
    _isLoading = newStore?.name == null;
    if (Get.isRegistered<CategoryController>()) {
      Get.find<CategoryController>().clearStoreCategoryList();
    }
  }

  void clearStoreData() {
    _popularStoreList = null;
    _latestStoreList = null;
    _topOfferStoreList = null;
    _featuredStoreList = null;
    _recommendedStoreList = null;
    _visitAgainStoreList = null;
    _storeModel = null;
    update();
  }
}

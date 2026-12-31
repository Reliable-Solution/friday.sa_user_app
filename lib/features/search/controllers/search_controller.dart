import 'package:flutter/foundation.dart';
import 'package:friday_sa/features/item/domain/models/item_model.dart';
import 'package:friday_sa/features/search/domain/models/popular_categories_model.dart';
import 'package:friday_sa/features/search/domain/models/search_suggestion_model.dart';
import 'package:friday_sa/features/store/domain/models/store_model.dart';
import 'package:get/get.dart';
import 'package:friday_sa/features/search/domain/services/search_service_interface.dart';

StoreModel _parseStoreModel(dynamic body) => StoreModel.fromJson(body);

class SearchController extends GetxController implements GetxService {
  SearchController({required this.searchServiceInterface});
  final SearchServiceInterface searchServiceInterface;

  List<Item>? _searchItemList;
  List<Item>? get searchItemList => _searchItemList;

  List<Item>? _allItemList;
  List<Item>? get allItemList => _allItemList;

  List<Item>? _suggestedItemList;
  List<Item>? get suggestedItemList => _suggestedItemList;

  List<Store>? _searchStoreList;
  List<Store>? get searchStoreList => _searchStoreList;

  List<Store>? _allStoreList;
  List<Store>? get allStoreList => _allStoreList;

  String? _searchText = '';
  String? get searchText => _searchText;

  String? _storeResultText = '';
  String? get storeResultText => _storeResultText;

  String? _itemResultText = '';
  String? get itemResultText => _itemResultText;

  num _lowerValue = 0;
  num get lowerValue => _lowerValue;

  num _upperValue = 0;
  num get upperValue => _upperValue;

  List<String> _historyList = [];
  List<String> get historyList => _historyList;

  bool _isSearchMode = true;
  bool get isSearchMode => _isSearchMode;

  final List<String> _sortList = ['ascending'.tr, 'descending'.tr];
  List<String> get sortList => _sortList;

  int _sortIndex = -1;
  int get sortIndex => _sortIndex;

  int _storeSortIndex = -1;
  int get storeSortIndex => _storeSortIndex;

  int _rating = -1;
  int get rating => _rating;

  int _storeRating = -1;
  int get storeRating => _storeRating;

  bool _isStore = false;
  bool get isStore => _isStore;

  bool _isAvailableItems = false;
  bool get isAvailableItems => _isAvailableItems;

  bool _isAvailableStore = false;
  bool get isAvailableStore => _isAvailableStore;

  bool _isDiscountedItems = false;
  bool get isDiscountedItems => _isDiscountedItems;

  bool _isDiscountedStore = false;
  bool get isDiscountedStore => _isDiscountedStore;

  bool _veg = false;
  bool get veg => _veg;

  bool _storeVeg = false;
  bool get storeVeg => _storeVeg;

  bool _nonVeg = false;
  bool get nonVeg => _nonVeg;

  bool _storeNonVeg = false;
  bool get storeNonVeg => _storeNonVeg;

  String? _searchHomeText = '';
  String? get searchHomeText => _searchHomeText;

  SearchSuggestionModel? _searchSuggestionModel;
  SearchSuggestionModel? get searchSuggestionModel => _searchSuggestionModel;

  List<PopularCategoryModel?>? _popularCategoryList;
  List<PopularCategoryModel?>? get popularCategoryList => _popularCategoryList;

  int _itemOffset = 1;
  int get itemOffset => _itemOffset;

  int? _itemTotalSize;
  int? get itemTotalSize => _itemTotalSize;

  bool _isItemPaginating = false;
  bool get isItemPaginating => _isItemPaginating;

  int _storeOffset = 1;
  int get storeOffset => _storeOffset;

  int? _storeTotalSize;
  int? get storeTotalSize => _storeTotalSize;

  bool _isStorePaginating = false;
  bool get isStorePaginating => _isStorePaginating;

  void toggleVeg() {
    _veg = !_veg;
    update();
  }

  void toggleStoreVeg() {
    _storeVeg = !_storeVeg;
    update();
  }

  void toggleNonVeg() {
    _nonVeg = !_nonVeg;
    update();
  }

  void toggleStoreNonVeg() {
    _storeNonVeg = !_storeNonVeg;
    update();
  }

  void toggleAvailableItems() {
    _isAvailableItems = !_isAvailableItems;
    update();
  }

  void toggleAvailableStore() {
    _isAvailableStore = !_isAvailableStore;
    update();
  }

  void toggleDiscountedItems() {
    _isDiscountedItems = !_isDiscountedItems;
    update();
  }

  void toggleDiscountedStore() {
    _isDiscountedStore = !_isDiscountedStore;
    update();
  }

  void setStore(bool isStore, {bool canUpdate = true}) {
    _isStore = isStore;
    if (canUpdate) {
      update();
    }
  }

  void setSearchMode(bool isSearchMode, {bool canUpdate = true}) {
    _isSearchMode = isSearchMode;
    if (isSearchMode) {
      _searchText = '';
      _itemResultText = '';
      _storeResultText = '';
      _allStoreList = null;
      _allItemList = null;
      _searchItemList = null;
      _searchStoreList = null;
      _sortIndex = -1;
      _storeSortIndex = -1;
      _isDiscountedItems = false;
      _isDiscountedStore = false;
      _isAvailableItems = false;
      _isAvailableStore = false;
      _veg = false;
      _storeVeg = false;
      _nonVeg = false;
      _storeNonVeg = false;
      _rating = -1;
      _storeRating = -1;
      _upperValue = 0;
      _lowerValue = 0;
      _itemOffset = 1;
      _storeOffset = 1;
      _itemTotalSize = null;
      _storeTotalSize = null;
      _isItemPaginating = false;
      _isStorePaginating = false;
    }
    if (_isStore) {
      _isStore = !_isStore;
    }
    if (canUpdate) {
      update();
    }
  }

  void setLowerAndUpperValue(num lower, num upper) {
    _lowerValue = lower;
    _upperValue = upper;
    update();
  }

  void sortItemSearchList() {
    _searchItemList = searchServiceInterface.sortItemSearchList(
      _allItemList,
      _upperValue,
      _lowerValue,
      _rating,
      _veg,
      _nonVeg,
      _isAvailableItems,
      _isDiscountedItems,
      _sortIndex,
    );
    update();
  }

  void sortStoreSearchList() {
    _searchStoreList = searchServiceInterface.sortStoreSearchList(
      _allStoreList,
      _storeRating,
      _storeVeg,
      _storeNonVeg,
      _isAvailableStore,
      _isDiscountedStore,
      _storeSortIndex,
    );
    update();
  }

  void setSearchText(String text) {
    _searchText = text;
    update();
  }

  Future<void> getSuggestedItems() async {
    List<Item>? suggestedItemList = await searchServiceInterface
        .getSuggestedItems();
    if (suggestedItemList != null) {
      _suggestedItemList = [];
      _suggestedItemList!.addAll(suggestedItemList);
    }
    update();
  }

  Future<void> searchData(String? query, bool fromHome) async {
    if (query != null && query.isNotEmpty) {
      _searchHomeText = query;
      _searchText = query;
      _rating = -1;
      _storeRating = -1;
      _upperValue = 0;
      _lowerValue = 0;
      _searchStoreList = null;
      _allStoreList = null;
      _searchItemList = null;
      _allItemList = null;
      _itemOffset = 1;
      _storeOffset = 1;
      _itemTotalSize = null;
      _storeTotalSize = null;
      _isItemPaginating = false;
      _isStorePaginating = false;
      if (!_historyList.contains(query)) {
        _historyList.insert(0, query);
      }
      searchServiceInterface.saveSearchHistory(_historyList);
      _isSearchMode = false;
      if (!fromHome) {
        update();
      }

      final results = await Future.wait([
        searchServiceInterface.getSearchData(query, false, offset: 1, limit: 10),
        searchServiceInterface.getSearchData(query, true, offset: 1, limit: 10),
      ]);

      if (_searchText != query) return;

      Response itemResponse = results[0];
      Response storeResponse = results[1];

      if (itemResponse.statusCode == 200) {
        _itemResultText = query;
        _searchItemList = [];
        _allItemList = [];
        if (itemResponse.body != null) {
          final itemModel = ItemModel.fromJson(itemResponse.body);
          _itemTotalSize = itemModel.totalSize;
          if (itemModel.items != null) {
            _searchItemList!.addAll(itemModel.items!);
            _allItemList!.addAll(itemModel.items!);
          }
        }
      } else {
        _searchItemList = [];
        _allItemList = [];
      }

      if (storeResponse.statusCode == 200) {
        _storeResultText = query;
        _searchStoreList = [];
        _allStoreList = [];
        if (storeResponse.body != null) {
          final storeModel = await compute(_parseStoreModel, storeResponse.body);
          if (_searchText != query) return;
          _storeTotalSize = storeModel.totalSize;
          if (storeModel.stores != null) {
            _searchStoreList!.addAll(storeModel.stores!);
            _allStoreList!.addAll(storeModel.stores!);
          }
        }
      } else {
        _searchStoreList = [];
        _allStoreList = [];
      }

      update();
    }
  }

  Future<void> getPaginatedSearchData({
    required String query,
    required bool isStore,
    required int offset,
    int limit = 20,
  }) async {
    if (query.isEmpty) return;
    if (offset > 1 &&
        ((isStore && _isStorePaginating) || (!isStore && _isItemPaginating))) {
      return;
    }

    if (isStore) {
      _isStorePaginating = true;
    } else {
      _isItemPaginating = true;
    }
    update();

    final Response response = await searchServiceInterface.getSearchData(
      query,
      isStore,
      offset: offset,
      limit: limit,
    );

    if (_searchText != query) {
      _isStorePaginating = false;
      _isItemPaginating = false;
      update();
      return;
    }

    if (isStore) {
      if (response.statusCode == 200 && response.body != null) {
        final storeModel = await compute(_parseStoreModel, response.body);
        if (_searchText != query) {
          _isStorePaginating = false;
          update();
          return;
        }
        final List<Store> newStores = storeModel.stores ?? [];
        if (offset == 1) {
          _allStoreList = [];
          _searchStoreList = [];
        } else {
          _allStoreList ??= [];
          _searchStoreList ??= [];
        }
        _allStoreList!.addAll(newStores);
        _storeOffset = offset;
        _storeTotalSize = storeModel.totalSize ?? _storeTotalSize;

        if (_hasActiveStoreFilter) {
          _searchStoreList = searchServiceInterface.sortStoreSearchList(
            _allStoreList,
            _storeRating,
            _storeVeg,
            _storeNonVeg,
            _isAvailableStore,
            _isDiscountedStore,
            _storeSortIndex,
          );
        } else {
          _searchStoreList!.addAll(newStores);
        }
      }
      _isStorePaginating = false;
    } else {
      if (response.statusCode == 200 && response.body != null) {
        final itemModel = ItemModel.fromJson(response.body);
        final List<Item> newItems = itemModel.items ?? [];
        if (offset == 1) {
          _allItemList = [];
          _searchItemList = [];
        } else {
          _allItemList ??= [];
          _searchItemList ??= [];
        }
        _allItemList!.addAll(newItems);
        _itemOffset = offset;
        _itemTotalSize = itemModel.totalSize ?? _itemTotalSize;

        if (_hasActiveItemFilter) {
          _searchItemList = searchServiceInterface.sortItemSearchList(
            _allItemList,
            _upperValue,
            _lowerValue,
            _rating,
            _veg,
            _nonVeg,
            _isAvailableItems,
            _isDiscountedItems,
            _sortIndex,
          );
        } else {
          _searchItemList!.addAll(newItems);
        }
      }
      _isItemPaginating = false;
    }

    update();
  }

  bool get _hasActiveItemFilter =>
      _upperValue > 0 ||
      _lowerValue > 0 ||
      _rating != -1 ||
      _veg ||
      _nonVeg ||
      _isAvailableItems ||
      _isDiscountedItems ||
      _sortIndex != -1;

  bool get _hasActiveStoreFilter =>
      _storeRating != -1 ||
      _storeVeg ||
      _storeNonVeg ||
      _isAvailableStore ||
      _isDiscountedStore ||
      _storeSortIndex != -1;

  void getHistoryList() {
    _isSearchMode = true;
    _searchText = '';
    _historyList = [];
    _historyList.addAll(searchServiceInterface.getSearchAddress());
  }

  void removeHistory(int index) {
    _historyList.removeAt(index);
    searchServiceInterface.saveSearchHistory(_historyList);
    update();
  }

  Future<void> clearSearchHistory() async {
    searchServiceInterface.clearSearchHistory();
    _historyList = [];
    update();
  }

  void setRating(int rate) {
    if (_rating == rate) {
      _rating = -1;
    } else {
      _rating = rate;
    }
    update();
  }

  void setStoreRating(int rate) {
    if (_storeRating == rate) {
      _storeRating = -1;
    } else {
      _storeRating = rate;
    }
    update();
  }

  void setSortIndex(int index) {
    if (_sortIndex == index) {
      _sortIndex = -1;
    } else {
      _sortIndex = index;
    }
    update();
  }

  void setStoreSortIndex(int index) {
    if (_storeSortIndex == index) {
      _storeSortIndex = -1;
    } else {
      _storeSortIndex = index;
    }
    update();
  }

  void resetFilter() {
    _rating = -1;
    _upperValue = 0;
    _lowerValue = 0;
    _isAvailableItems = false;
    _isDiscountedItems = false;
    _veg = false;
    _nonVeg = false;
    _sortIndex = -1;
    update();
  }

  void resetStoreFilter() {
    _storeRating = -1;
    _isAvailableStore = false;
    _isDiscountedStore = false;
    _storeVeg = false;
    _storeNonVeg = false;
    _storeSortIndex = -1;
    update();
  }

  void clearSearchHomeText() {
    _searchHomeText = '';
    update();
  }

  Future<List<String>> getSearchSuggestions(String searchText) async {
    List<String> items = <String>[];
    _searchSuggestionModel = await searchServiceInterface.getSearchSuggestions(
      searchText,
    );
    if (_searchSuggestionModel != null) {
      for (var item in _searchSuggestionModel!.items!) {
        items.add(item.name!);
      }
      for (var store in _searchSuggestionModel!.stores!) {
        items.add(store.name!);
      }
    }
    return items;
  }

  Future<void> getPopularCategories() async {
    _popularCategoryList = null;
    _popularCategoryList = await searchServiceInterface.getPopularCategories();
    update();
  }
}

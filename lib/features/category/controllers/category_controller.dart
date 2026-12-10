import 'package:flutter/material.dart';
import 'package:friday_sa/common/enums/data_source_enum.dart';
import 'package:friday_sa/features/category/domain/models/category_model.dart';
import 'package:friday_sa/features/item/domain/models/item_model.dart';
import 'package:friday_sa/features/store/domain/models/store_model.dart';
import 'package:get/get.dart';
import 'package:friday_sa/features/category/domain/services/category_service_interface.dart';
import 'package:friday_sa/helper/string_extension.dart';
import '../../store/controllers/store_controller.dart';

class CategoryController extends GetxController implements GetxService {
  CategoryController({required this.categoryServiceInterface});
  final CategoryServiceInterface categoryServiceInterface;

  List<CategoryModel>? _categoryList;
  List<CategoryModel>? get categoryList => _categoryList;

  List<CategoryModel> _storeCategoryList = [];
  List<CategoryModel> get storeCategoryList => _storeCategoryList;

  List<CategoryModel>? _subCategoryList;
  List<CategoryModel>? get subCategoryList => _subCategoryList;

  List<Item>? _categoryItemList;
  List<Item>? get categoryItemList => _categoryItemList;

  List<Store>? _categoryStoreList;
  List<Store>? get categoryStoreList => _categoryStoreList;

  List<Item>? _searchItemList = [];
  List<Item>? get searchItemList => _searchItemList;

  List<Store>? _searchStoreList = [];
  List<Store>? get searchStoreList => _searchStoreList;

  List<bool>? _interestSelectedList;
  List<bool>? get interestSelectedList => _interestSelectedList;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  int? _pageSize;
  int? get pageSize => _pageSize;

  int? _restPageSize;
  int? get restPageSize => _restPageSize;

  bool _isSearching = false;
  bool get isSearching => _isSearching;

  int _subCategoryIndex = 0;
  int get subCategoryIndex => _subCategoryIndex;

  String _type = 'all';
  String get type => _type;

  bool _isStore = false;
  bool get isStore => _isStore;

  String? _searchText = '';
  String? get searchText => _searchText;

  int _itemOffset = 1;
  int get itemOffset => _itemOffset;

  int _storeOffset = 1;
  int get storeOffset => _storeOffset;

  int get offset => _isStore ? _storeOffset : _itemOffset;
  final ScrollController _subCatScrollController = ScrollController();
  ScrollController get subCatScrollController => _subCatScrollController;
  ScrollController? mainScrollController;

  void clearCategoryList() {
    _categoryList = null;
    _storeCategoryList = [];
    _subCategoryList = null;
    _categoryItemList = null;
    _categoryStoreList = null;
    _searchItemList = [];
    _searchStoreList = [];
    _itemOffset = 1;
    _storeOffset = 1;
    update();
  }

  void clearStoreCategoryList({bool canUpdate = false}) {
    _storeCategoryList = [];
    _subCategoryList = null;
    _subCategoryIndex = 0;
    if (canUpdate) {
      update();
    }
  }

  Future<void> getCategoryList(
    bool reload, {
    bool allCategory = false,
    DataSourceEnum dataSource = DataSourceEnum.local,
    bool fromRecall = false,
  }) async {
    if (_categoryList == null || reload || fromRecall) {
      if (reload) {
        _categoryList = null;
      }
      List<CategoryModel>? categoryList;
      if (dataSource == DataSourceEnum.local) {
        categoryList = await categoryServiceInterface.getCategoryList(
          allCategory,
          source: DataSourceEnum.local,
        );
        _prepareCategoryList(categoryList);
        getCategoryList(
          false,
          fromRecall: true,
          allCategory: allCategory,
          dataSource: DataSourceEnum.client,
        );
      } else {
        categoryList = await categoryServiceInterface.getCategoryList(
          allCategory,
          source: DataSourceEnum.client,
        );
        _prepareCategoryList(categoryList);
      }
    }
  }

  _prepareCategoryList(List<CategoryModel>? categoryList) {
    if (categoryList != null) {
      List<CategoryModel> categories = [];
      List<bool> interestSelectedList = [];
      categories.addAll(categoryList);
      for (int i = 0; i < categories.length; i++) {
        interestSelectedList.add(false);
      }
      _categoryList = categories;
      _interestSelectedList = interestSelectedList;
    }
    update();
  }

  Future<List<CategoryModel>?> getStoreCategoryList(
    bool reload, {
    required String storeId,
    DataSourceEnum dataSource = DataSourceEnum.local,
    bool fromRecall = false,
  }) async {
    List<CategoryModel>? list;
    if (_storeCategoryList.isEmpty || reload || fromRecall) {
      if (reload) {
        _storeCategoryList = [];
        WidgetsBinding.instance.addPostFrameCallback((_) {
          update();
        });
      }
      List<CategoryModel>? storeCategoryList;
      if (dataSource == DataSourceEnum.local) {
        storeCategoryList = await categoryServiceInterface.getStoreCategoryList(
          storeId,
          source: DataSourceEnum.local,
        );
        _prepareStoreCategoryList(storeCategoryList);
        list = storeCategoryList;
        getStoreCategoryList(
          false,
          fromRecall: true,
          storeId: storeId,
          dataSource: DataSourceEnum.client,
        );
      } else {
        storeCategoryList = await categoryServiceInterface.getStoreCategoryList(
          storeId,
          source: DataSourceEnum.client,
        );
        "=====>>> storeCategoryList _store!.categoryIds ${storeCategoryList?.length}"
            .print;
        list = storeCategoryList;
        _prepareStoreCategoryList(storeCategoryList);
        Get.find<StoreController>().setCategoryList();
        Get.find<StoreController>().update();
      }
    }
    return list;
  }

  _prepareStoreCategoryList(List<CategoryModel>? storeCategoryList) {
    if (storeCategoryList != null) {
      for (var category in storeCategoryList) {
        if (!_storeCategoryList.any((element) => category.id == element.id)) {
          _storeCategoryList.add(category);
        }
      }
    }
    update();
  }

  Future<List<CategoryModel>?> getSubCategoryList(
    String? categoryID, {
    String? storeId,
    bool loadCategoryItems = true,
  }) async {
    _subCategoryIndex = 0;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_subCatScrollController.hasClients) {
        _subCatScrollController.jumpTo(0);
      }
      if (storeId == null &&
          mainScrollController != null &&
          mainScrollController!.hasClients) {
        mainScrollController!.animateTo(
          0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
    _subCategoryList = null;
    _categoryItemList = null;
    List<CategoryModel>? subCategoryList = await categoryServiceInterface
        .getSubCategoryList(categoryID, storeId: storeId);

    if (subCategoryList != null) {
      _subCategoryList = [];
      _subCategoryList!.addAll(subCategoryList);
      if (loadCategoryItems) {
        getCategoryItemList(
          subCategoryList.isNotEmpty
              ? subCategoryList[0].id.toString()
              : categoryID,
          1,
          'all',
          false,
        );
      }
    }
    return _subCategoryList;
  }

  void setSubCategoryIndex(int index, String? categoryID) {
    _subCategoryIndex = index;
    if (_isStore) {
      getCategoryStoreList(
        (_subCategoryIndex != -1 &&
                _subCategoryList != null &&
                _subCategoryList!.isNotEmpty)
            ? _subCategoryList![index].id.toString()
            : categoryID,
        1,
        _type,
        true,
      );
    } else {
      getCategoryItemList(
        (_subCategoryIndex != -1 &&
                _subCategoryList != null &&
                _subCategoryList!.isNotEmpty)
            ? _subCategoryList![index].id.toString()
            : categoryID,
        1,
        _type,
        true,
      );
    }
    update();
    if (mainScrollController != null && mainScrollController!.hasClients) {
      mainScrollController!.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> getCategoryItemList(
    String? categoryID,
    int offset,
    String type,
    bool notify,
  ) async {
    _itemOffset = offset;
    if (offset == 1) {
      if (_type == type) {
        _isSearching = false;
      }
      _type = type;
      if (notify) {
        update();
      }
      _categoryItemList = null;
    }
    ItemModel? categoryItem = await categoryServiceInterface
        .getCategoryItemList(categoryID, offset, type);
    if (categoryItem != null) {
      if (offset == 1) {
        _categoryItemList = [];
      }
      _categoryItemList!.addAll(categoryItem.items!);
      _pageSize = categoryItem.totalSize;
      _isLoading = false;
    }
    update();
  }

  Future<void> getCategoryStoreList(
    String? categoryID,
    int offset,
    String type,
    bool notify,
  ) async {
    _storeOffset = offset;
    if (offset == 1) {
      if (_type == type) {
        _isSearching = false;
      }
      _type = type;
      if (notify) {
        update();
      }
      _categoryStoreList = null;
    }
    StoreModel? categoryStore = await categoryServiceInterface
        .getCategoryStoreList(categoryID, offset, type);
    if (categoryStore != null) {
      if (offset == 1) {
        _categoryStoreList = [];
      }
      _categoryStoreList!.addAll(categoryStore.stores!);
      _restPageSize = categoryStore.totalSize;
      _isLoading = false;
    }
    update();
  }

  Future<void> searchData(
    String? query,
    String? categoryID,
    String type,
  ) async {
    if ((_isStore && query!.isNotEmpty) ||
        (!_isStore && query!.isNotEmpty /*&& query != _itemResultText*/ )) {
      _searchText = query;
      _type = type;
      _isStore ? _searchStoreList = null : _searchItemList = null;
      _isSearching = true;
      update();

      Response response = await categoryServiceInterface.getSearchData(
        query,
        categoryID,
        _isStore,
        type,
      );
      if (response.statusCode == 200) {
        if (query.isEmpty) {
          _isStore ? _searchStoreList = [] : _searchItemList = [];
        } else {
          if (_isStore) {
            _searchStoreList = [];
            _searchStoreList!.addAll(
              StoreModel.fromJson(response.body).stores!,
            );
            update();
          } else {
            _searchItemList = [];
            _searchItemList!.addAll(ItemModel.fromJson(response.body).items!);
          }
        }
      }
      update();
    }
  }

  void toggleSearch() {
    _isSearching = !_isSearching;
    _searchItemList = [];
    if (_categoryItemList != null) {
      _searchItemList!.addAll(_categoryItemList!);
    }
    update();
  }

  void showBottomLoader() {
    _isLoading = true;
    update();
  }

  Future<bool> saveInterest(List<int?> interests) async {
    _isLoading = true;
    update();
    bool isSuccess = await categoryServiceInterface.saveUserInterests(
      interests,
    );
    _isLoading = false;
    update();
    return isSuccess;
  }

  void addInterestSelection(int index) {
    _interestSelectedList![index] = !_interestSelectedList![index];
    update();
  }

  void setRestaurant(bool isRestaurant) {
    _isStore = isRestaurant;
    update();
  }
}

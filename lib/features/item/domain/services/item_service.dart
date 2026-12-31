import 'package:get/get.dart';
import 'package:friday_sa/common/enums/data_source_enum.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';
import 'package:friday_sa/features/item/domain/models/basic_medicine_model.dart';
import 'package:friday_sa/features/item/domain/models/common_condition_model.dart';
import 'package:friday_sa/features/item/domain/models/item_model.dart';
import 'package:friday_sa/features/cart/domain/models/cart_model.dart';
import 'package:friday_sa/features/item/domain/repositories/item_repository_interface.dart';
import 'package:friday_sa/features/item/domain/services/item_service_interface.dart';
import 'package:friday_sa/helper/module_helper.dart';

class ItemService implements ItemServiceInterface {
  ItemService({required this.itemRepositoryInterface});
  final ItemRepositoryInterface itemRepositoryInterface;

  @override
  Future<List<Item>?> getPopularItemList(
    String type,
    DataSourceEnum? source,
  ) async {
    return await itemRepositoryInterface.getList(
      type: type,
      isPopularItem: true,
      source: source,
    );
  }

  @override
  Future<ItemModel?> getReviewedItemList(
    String type,
    DataSourceEnum? source,
  ) async {
    return await itemRepositoryInterface.getList(
      type: type,
      isReviewedItem: true,
      source: source,
    );
  }

  @override
  Future<ItemModel?> getFeaturedCategoriesItemList(
    DataSourceEnum? source,
  ) async {
    return await itemRepositoryInterface.getList(
      isFeaturedCategoryItems: true,
      source: source,
    );
  }

  @override
  Future<List<Item>?> getRecommendedItemList(
    String type,
    DataSourceEnum? source,
  ) async {
    return await itemRepositoryInterface.getList(
      type: type,
      isRecommendedItems: true,
      source: source,
    );
  }

  @override
  Future<List<Item>?> getDiscountedItemList(
    String type,
    DataSourceEnum? source,
  ) async {
    return await itemRepositoryInterface.getList(
      isDiscountedItems: true,
      type: type,
      source: source,
    );
  }

  @override
  Future<Item?> getItemDetails(int? itemID) async {
    return await itemRepositoryInterface.get(itemID.toString());
  }

  @override
  Future<BasicMedicineModel?> getBasicMedicine(DataSourceEnum source) async {
    return itemRepositoryInterface.getBasicMedicine(source);
  }

  @override
  Future<List<CommonConditionModel>?> getCommonConditions() async {
    return await itemRepositoryInterface.getList(isCommonConditions: true);
  }

  @override
  Future<List<Item>?> getConditionsWiseItems(int id) async {
    return await itemRepositoryInterface.get(
      id.toString(),
      isConditionWiseItem: true,
    );
  }

  @override
  List<bool> initializeCartAddonActiveList(
    List<AddOn>? addOnIds,
    List<AddOns>? addOns,
  ) {
    List<int?> addOnIdList = [];
    List<bool> addOnActiveList = [];
    for (var addOnId in addOnIds ?? <AddOn>[]) {
      addOnIdList.add(addOnId.id);
    }
    for (var addOn in addOns ?? <AddOns>[]) {
      if (addOnIdList.contains(addOn.id)) {
        addOnActiveList.add(true);
      } else {
        addOnActiveList.add(false);
      }
    }
    return addOnActiveList;
  }

  @override
  List<int?> initializeCartAddonsQtyList(
    List<AddOn>? addOnIds,
    List<AddOns>? addOns,
  ) {
    List<int?> addOnIdList = [];
    List<int?> addOnQtyList = [];
    for (var addOnId in addOnIds ?? <AddOn>[]) {
      addOnIdList.add(addOnId.id);
    }
    for (var addOn in addOns ?? <AddOns>[]) {
      if (addOnIdList.contains(addOn.id)) {
        addOnQtyList.add(addOnIds![addOnIdList.indexOf(addOn.id)].quantity);
      } else {
        addOnQtyList.add(1);
      }
    }
    return addOnQtyList;
  }

  @override
  List<bool> collapseVariation(List<FoodVariation>? foodVariations) {
    List<bool> collapseVariation = [];
    for (int index = 0; index < (foodVariations?.length ?? 0); index++) {
      collapseVariation.add(true);
    }
    return collapseVariation;
  }

  @override
  List<int> initializeCartVariationIndexes(
    List<Variation>? variation,
    List<ChoiceOptions>? choiceOptions,
  ) {
    List<int> variationIndex = [];
    List<String> variationTypes = [];
    if (variation != null &&
        variation.isNotEmpty &&
        variation[0].type != null) {
      variationTypes.addAll(variation[0].type!.split('-'));
    }
    int varIndex = 0;
    for (var choiceOption in choiceOptions ?? <ChoiceOptions>[]) {
      final options = choiceOption.options ?? [];
      for (int index = 0; index < options.length; index++) {
        if (varIndex < variationTypes.length &&
            options[index].trim().replaceAll(' ', '') ==
                variationTypes[varIndex].trim()) {
          variationIndex.add(index);
          break;
        }
      }
      varIndex++;
    }
    return variationIndex;
  }

  @override
  List<List<bool?>> initializeSelectedVariation(
    List<FoodVariation>? foodVariations,
  ) {
    List<List<bool?>> selectedVariations = [];
    for (int index = 0; index < (foodVariations?.length ?? 0); index++) {
      selectedVariations.add([]);
      final values = foodVariations![index].variationValues ?? [];
      for (int i = 0; i < values.length; i++) {
        selectedVariations[index].add(false);
      }
    }
    return selectedVariations;
  }

  @override
  List<bool> initializeCollapseVariation(List<FoodVariation>? foodVariations) {
    List<bool> collapseVariation = [];
    for (int index = 0; index < (foodVariations?.length ?? 0); index++) {
      collapseVariation.add(true);
    }
    return collapseVariation;
  }

  @override
  List<int> initializeVariationIndexes(List<ChoiceOptions>? choiceOptions) {
    List<int> variationIndex = [];
    for (int i = 0; i < (choiceOptions?.length ?? 0); i++) {
      variationIndex.add(0);
    }
    return variationIndex;
  }

  @override
  List<bool> initializeAddonActiveList(List<AddOns>? addOns) {
    List<bool> addOnActiveList = [];
    for (int i = 0; i < (addOns?.length ?? 0); i++) {
      addOnActiveList.add(false);
    }
    return addOnActiveList;
  }

  @override
  List<int> initializeAddonQtyList(List<AddOns>? addOns) {
    List<int> addOnQtyList = [];
    for (int i = 0; i < (addOns?.length ?? 0); i++) {
      addOnQtyList.add(1);
    }
    return addOnQtyList;
  }

  @override
  Future<String> prepareVariationType(
    List<ChoiceOptions>? choiceOptions,
    List<int>? variationIndex,
  ) async {
    String variationType = '';
    if (!ModuleHelper.getModuleConfig(
      ModuleHelper.getModule() != null
          ? ModuleHelper.getModule()!.moduleType
          : ModuleHelper.getCacheModule()!.moduleType,
    ).newVariation!) {
      List<String> variationList = [];
      final optionsList = choiceOptions ?? [];
      for (int index = 0; index < optionsList.length; index++) {
        final options = optionsList[index].options ?? [];
        if (variationIndex != null &&
            variationIndex.length > index &&
            options.length > variationIndex[index]) {
          variationList.add(
            options[variationIndex[index]].replaceAll(' ', ''),
          );
        }
      }
      bool isFirst = true;
      for (var variation in variationList) {
        if (isFirst) {
          variationType = '$variationType$variation';
          isFirst = false;
        } else {
          variationType = '$variationType-$variation';
        }
      }
    }
    return variationType;
  }

  @override
  int setAddOnQuantity(bool isIncrement, int addOnQty) {
    int qty = addOnQty;
    if (isIncrement) {
      qty = qty + 1;
    } else {
      qty = qty - 1;
    }
    return qty;
  }

  @override
  Future<int> setQuantity(
    bool isIncrement,
    bool moduleStock,
    int? stock,
    int qty,
    int? quantityLimit, {
    bool getxSnackBar = false,
  }) async {
    int quantity = qty;
    if (isIncrement) {
      if (moduleStock && quantity >= stock!) {
      } else {
        if (quantityLimit != null) {
          if (quantity >= quantityLimit && quantityLimit != 0) {
          } else {
            quantity = quantity + 1;
          }
        } else {
          quantity = quantity + 1;
        }
      }
    } else {
      quantity = quantity - 1;
    }
    return quantity;
  }

  @override
  List<List<bool?>> setNewCartVariationIndex(
    int index,
    int i,
    List<FoodVariation>? foodVariations,
    List<List<bool?>> selectedVariations,
  ) {
    List<List<bool?>> resultVariations = selectedVariations;
    if (foodVariations == null ||
        index >= foodVariations.length ||
        index >= resultVariations.length) {
      return resultVariations;
    }
    final variation = foodVariations[index];
    if (!(variation.multiSelect ?? false)) {
      for (int j = 0; j < resultVariations[index].length; j++) {
        if (variation.required ?? false) {
          resultVariations[index][j] = j == i;
        } else {
          if (resultVariations[index][j] == true) {
            resultVariations[index][j] = false;
          } else {
            resultVariations[index][j] = j == i;
          }
        }
      }
    } else {
      if (i < resultVariations[index].length &&
          resultVariations[index][i] != true &&
          variation.max != null &&
          selectedVariationLength(resultVariations, index) >= variation.max!) {
        showCustomSnackBar(
          '${'maximum_variation_for'.tr} ${variation.name} ${'is'.tr} ${variation.max}',
          getXSnackBar: true,
        );
      } else if (i < resultVariations[index].length) {
        resultVariations[index][i] = !(resultVariations[index][i] ?? false);
      }
    }
    return resultVariations;
  }

  @override
  int selectedVariationLength(List<List<bool?>> selectedVariations, int index) {
    int length = 0;
    for (bool? isSelected in selectedVariations[index]) {
      if (isSelected!) {
        length++;
      }
    }
    return length;
  }

  @override
  num? getStartingPrice(Item item) {
    num? startingPrice = 0;
    if (item.choiceOptions != null && item.choiceOptions!.isNotEmpty) {
      List<num?> priceList = [];
      for (var variation in item.variations!) {
        priceList.add(variation.price);
      }
      priceList.sort((a, b) => a!.compareTo(b!));
      startingPrice = priceList[0];
    } else {
      startingPrice = item.price;
    }
    return startingPrice;
  }

  @override
  Future<int> isExistInCartForBottomSheet(
    List<CartModel> cartList,
    int? itemId,
    int? cartIndex,
    List<List<bool?>>? variations,
  ) async {
    for (int index = 0; index < cartList.length; index++) {
      if (cartList[index].item!.id == itemId) {
        if (index == cartIndex) {
          return -1;
        } else {
          if (variations != null && variations.isNotEmpty) {
            bool same = false;
            for (int i = 0; i < variations.length; i++) {
              for (int j = 0; j < variations[i].length; j++) {
                if (variations[i][j] == cartList[index].foodVariations![i][j]) {
                  same = true;
                } else {
                  same = false;
                  break;
                }
              }
              if (!same) {
                break;
              }
            }
            if (!same) {
              continue;
            }
            if (same) {
              return index;
            } else {
              return -1;
            }
          } else {
            return index;
          }
        }
      }
    }
    return -1;
  }
}

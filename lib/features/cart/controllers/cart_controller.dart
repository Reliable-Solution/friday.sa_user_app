import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:friday_sa/features/item/domain/models/item_model.dart';
import 'package:friday_sa/common/models/module_model.dart';
import 'package:friday_sa/features/cart/domain/models/cart_model.dart';
import 'package:friday_sa/features/cart/domain/models/online_cart_model.dart';
import 'package:friday_sa/features/cart/domain/services/cart_service_interface.dart';
import 'package:friday_sa/features/checkout/domain/models/place_order_body_model.dart';
import 'package:friday_sa/features/home/screens/home_screen.dart';
import 'package:friday_sa/features/item/controllers/item_controller.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/helper/auth_helper.dart';
import 'package:friday_sa/helper/date_converter.dart';
import 'package:friday_sa/helper/module_helper.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';
import 'package:friday_sa/helper/price_converter.dart';

class CartController extends GetxController implements GetxService {
  CartController({required this.cartServiceInterface});
  final CartServiceInterface cartServiceInterface;

  List<CartModel> _cartList = [];
  List<CartModel> get cartList => _cartList;

  Future<void>? _cartDataFuture;

  num _subTotal = 0;
  num get subTotal => _subTotal;

  num _itemPrice = 0;
  num get itemPrice => _itemPrice;

  num _itemDiscountPrice = 0;
  num get itemDiscountPrice => _itemDiscountPrice;

  num _addOns = 0;
  num get addOns => _addOns;

  num _variationPrice = 0;
  num get variationPrice => _variationPrice;

  List<List<AddOns>> _addOnsList = [];
  List<List<AddOns>> get addOnsList => _addOnsList;

  List<bool> _availableList = [];
  List<bool> get availableList => _availableList;

  List<String> notAvailableList = [
    'Remove it from my cart',
    'I’ll wait until it’s restocked',
    'Please cancel the order',
    'Call me ASAP',
    'Notify me when it’s back',
  ];
  bool _addCutlery = false;
  bool get addCutlery => _addCutlery;

  int _notAvailableIndex = -1;
  int get notAvailableIndex => _notAvailableIndex;

  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _needExtraPackage = true;
  bool get needExtraPackage => _needExtraPackage;

  bool _isExpanded = false;
  bool get isExpanded => _isExpanded;

  int? _directAddCartItemIndex = -1;
  int? get directAddCartItemIndex => _directAddCartItemIndex;

  final Set<int> _loadingItemIds = {};
  Set<int> get loadingItemIds => _loadingItemIds;

  final Set<int> _loadingCartIds = {};
  Set<int> get loadingCartIds => _loadingCartIds;

  final Set<int> _activeAddToCartRequests = {};
  final Set<int> _activeQuantityRequests = {};

  bool isItemLoading(int itemId) {
    return _loadingItemIds.contains(itemId);
  }

  bool isCartItemLoading(int cartId) {
    return _loadingCartIds.contains(cartId);
  }

  void addItemToLoading(int itemId) {
    _loadingItemIds.add(itemId);
    update();
  }

  void removeItemFromLoading(int itemId) {
    _loadingItemIds.remove(itemId);
    update();
  }

  void setDirectlyAddToCartIndex(int? index) {
    _directAddCartItemIndex = index;
    update();
  }

  void toggleExtraPackage({bool willUpdate = true}) {
    _needExtraPackage = !_needExtraPackage;
    if (willUpdate) {
      update();
    }
  }

  void setAvailableIndex(int index, {bool willUpdate = true}) {
    _notAvailableIndex = cartServiceInterface.availableSelectedIndex(
      _notAvailableIndex,
      index,
    );
    if (willUpdate) {
      update();
    }
  }

  void updateCutlery({bool willUpdate = true}) {
    _addCutlery = !_addCutlery;
    if (willUpdate) {
      update();
    }
  }

  Future<void> forcefullySetModule(int moduleId) async {
    ModuleModel? module = cartServiceInterface.forcefullySetModule(
      Get.find<SplashController>().module,
      Get.find<SplashController>().moduleList,
      moduleId,
    );
    if (module != null) {
      await Get.find<SplashController>().setModule(module);
      HomeScreen.loadData(true);
    }
  }

  num calculationCart() {
    _addOnsList = [];
    _availableList = [];
    _itemPrice = 0;
    _itemDiscountPrice = 0;
    _addOns = 0;
    _variationPrice = 0;
    bool isFoodVariation = false;
    num variationWithoutDiscountPrice = 0;
    bool haveVariation = false;
    for (var cartModel in cartList) {
      if (cartModel.item == null) continue;
      isFoodVariation = ModuleHelper.getModuleConfig(
        cartModel.item?.moduleType,
      ).newVariation ?? false;
      num? discount = cartModel.item!.storeDiscount == 0
          ? cartModel.item!.discount
          : cartModel.item!.storeDiscount;
      String? discountType = cartModel.item!.storeDiscount == 0
          ? cartModel.item!.discountType
          : 'percent';

      List<AddOns> addOnList = cartServiceInterface.prepareAddonList(cartModel);

      _addOnsList.add(addOnList);
      _availableList.add(
        DateConverter.isAvailable(
          cartModel.item!.availableTimeStarts,
          cartModel.item!.availableTimeEnds,
        ),
      );

      _addOns = cartServiceInterface.calculateAddonPrice(
        _addOns,
        addOnList,
        cartModel,
      );

      _variationPrice = cartServiceInterface.calculateVariationPrice(
        isFoodVariation,
        cartModel,
        discount,
        discountType,
        _variationPrice,
      );

      variationWithoutDiscountPrice = cartServiceInterface
          .calculateVariationWithoutDiscountPrice(
            isFoodVariation,
            cartModel,
            variationWithoutDiscountPrice,
          );
      haveVariation = cartServiceInterface.checkVariation(
        isFoodVariation,
        cartModel,
      );

      num price = haveVariation
          ? variationWithoutDiscountPrice
          : (cartModel.item!.price! * cartModel.quantity!);
      num discountPrice = haveVariation
          ? (variationWithoutDiscountPrice - _variationPrice)
          : (price -
                (PriceConverter.convertWithDiscount(
                      cartModel.item!.price,
                      discount,
                      discountType,
                    )! *
                    cartModel.quantity!));

      _itemPrice = _itemPrice + price;
      _itemDiscountPrice = _itemDiscountPrice + discountPrice;

      haveVariation = false;
    }
    if (isFoodVariation) {
      _itemDiscountPrice =
          _itemDiscountPrice +
          (variationWithoutDiscountPrice - _variationPrice);
      _variationPrice = variationWithoutDiscountPrice;
      _subTotal = (_itemPrice - _itemDiscountPrice) + _addOns + _variationPrice;
    } else {
      _subTotal = _itemPrice - _itemDiscountPrice;
    }

    return _subTotal;
  }

  int? getCartId(int cartIndex) {
    return cartServiceInterface.getCartId(cartIndex, _cartList);
  }

  Future<void> setQuantity(
    bool isIncrement,
    int cartIndex,
    int? stock,
    int? quantityLimit,
  ) async {
    if (cartIndex < 0 || cartIndex >= _cartList.length) return;
    int? cartId = _cartList[cartIndex].id;
    int? itemId = (_cartList[cartIndex].item != null) ? _cartList[cartIndex].item!.id : null;
    
    if (cartId != null) {
      if (_loadingCartIds.contains(cartId)) {
        return;
      }
      _loadingCartIds.add(cartId);
    }
    if (itemId != null) {
      if (_activeQuantityRequests.contains(itemId)) {
        if (cartId != null) _loadingCartIds.remove(cartId);
        return;
      }
      _activeQuantityRequests.add(itemId);
      _loadingItemIds.add(itemId);
    }
    _isLoading = true;
    update();

    int oldQty = _cartList[cartIndex].quantity!;

    _cartList[cartIndex]
        .quantity = await cartServiceInterface.decideItemQuantity(
      isIncrement,
      _cartList,
      cartIndex,
      stock,
      quantityLimit,
      Get.find<SplashController>().configModel!.moduleConfig!.module!.stock!,
    );

    if (isIncrement && _cartList[cartIndex].quantity == oldQty) {
      _isLoading = false;
      if (cartId != null) {
        _loadingCartIds.remove(cartId);
      }
      if (itemId != null) {
        _activeQuantityRequests.remove(itemId);
        _loadingItemIds.remove(itemId);
      }
      update();
      bool moduleStock = Get.find<SplashController>().configModel!.moduleConfig!.module!.stock!;
       if (moduleStock && oldQty >= stock!) {
        showCustomSnackBar(
          'more_stock_is_not_available'.tr,
        );
      } else if (quantityLimit != null && oldQty >= quantityLimit && quantityLimit != 0) {
        showCustomSnackBar('${'maximum_quantity_limit'.tr} $quantityLimit');
      }
      return;
    }

    num discountedPrice = await cartServiceInterface.calculateDiscountedPrice(
      _cartList[cartIndex],
      _cartList[cartIndex].quantity!,
      ModuleHelper.getModuleConfig(
        _cartList[cartIndex].item!.moduleType,
      ).newVariation!,
    );
    if (Get.isRegistered<ItemController>() &&
        Get.find<ItemController>().item != null) {
      ItemController itemController = Get.find<ItemController>();
      if (itemController.item!.id == _cartList[cartIndex].item!.id) {
        await itemController.setExistInCart(
          itemController.item,
          itemController.selectedVariations,
          notify: true,
        );
      }
    }

    bool success = await updateCartQuantityOnline(
      _cartList[cartIndex].id!,
      discountedPrice,
      _cartList[cartIndex].quantity!,
    );
    if (!success) {
      _cartList[cartIndex].quantity = oldQty;
      calculationCart();
      update();
    }
  }

  Future<void> removeFromCart(int index, {Item? item}) async {
    int cartId = _cartList[index].id!;
    _cartList.removeAt(index);
    update();
    if (Get.isRegistered<ItemController>() &&
        Get.find<ItemController>().item != null) {
      ItemController itemController = Get.find<ItemController>();
      await itemController.setExistInCart(
        itemController.item,
        itemController.selectedVariations,
        notify: true,
      );
    }
    await removeCartItemOnline(cartId, item: item);
  }

  Future<void> clearCartList({bool canRemoveOnline = true}) async {
    _cartList = [];
    if ((AuthHelper.isLoggedIn() || AuthHelper.isGuestLoggedIn()) &&
        (ModuleHelper.getModule() != null ||
            ModuleHelper.getCacheModule() != null) &&
        canRemoveOnline) {
      clearCartOnline();
    }
  }

  int isExistInCart(
    int? itemID,
    String variationType,
    bool isUpdate,
    int? cartIndex,
  ) {
    return cartServiceInterface.isExistInCart(
      _cartList,
      itemID,
      variationType,
      isUpdate,
      cartIndex,
    );
  }

  bool existAnotherStoreItem(int? storeID, int? moduleId) {
    return cartServiceInterface.existAnotherStoreItem(
      storeID,
      moduleId,
      _cartList,
    );
  }

  void setCurrentIndex(int index, bool notify) {
    _currentIndex = index;
    if (notify) {
      update();
    }
  }

  void forceResetLoading({bool notify = false}) {
    _isLoading = false;
    _directAddCartItemIndex = -1;
    _loadingItemIds.clear();
    _loadingCartIds.clear();
    _activeAddToCartRequests.clear();
    _activeQuantityRequests.clear();
    if (notify) {
      update();
    }
  }

  Future<bool> addToCartOnline(OnlineCart cart) async {
    if (cart.itemId != null) {
      if (_activeAddToCartRequests.contains(cart.itemId!)) {
        return false;
      }
      _activeAddToCartRequests.add(cart.itemId!);
      _loadingItemIds.add(cart.itemId!);
    }
    _isLoading = true;
    bool success = false;
    update();
    try {
      List<OnlineCartModel>? onlineCartList = await cartServiceInterface
          .addToCartOnline(cart);
      if (onlineCartList != null) {
        _cartList = [];
        _cartList.addAll(
          cartServiceInterface.formatOnlineCartToLocalCart(
            onlineCartModel: onlineCartList,
          ),
        );
        calculationCart();
        success = true;
      }
    } catch (e) {
      debugPrint('Error adding to cart online: $e');
    } finally {
      _isLoading = false;
      if (cart.itemId != null) {
        _activeAddToCartRequests.remove(cart.itemId!);
        _loadingItemIds.remove(cart.itemId!);
      }
      update();
    }

    return success;
  }

  Future<bool> updateCartOnline(OnlineCart cart) async {
    _isLoading = true;
    bool success = false;
    update();
    try {
      List<OnlineCartModel>? onlineCartList = await cartServiceInterface
          .updateCartOnline(cart);
      if (onlineCartList != null) {
        _cartList = [];
        _cartList.addAll(
          cartServiceInterface.formatOnlineCartToLocalCart(
            onlineCartModel: onlineCartList,
          ),
        );
        calculationCart();
        success = true;
      }
    } catch (e) {
      debugPrint('Error updating cart online: $e');
    } finally {
      _isLoading = false;
      update();
    }

    return success;
  }

  Future<bool> updateCartQuantityOnline(
    int cartId,
    num price,
    int quantity,
  ) async {
    int? targetItemId;
    for (var cart in _cartList) {
      if (cart.id == cartId && cart.item != null) {
        targetItemId = cart.item!.id;
        break;
      }
    }
    
    // Immediate local calculation update for instant responsive UI
    calculationCart();
    update();

    bool success = false;
    try {
      success = await cartServiceInterface.updateCartQuantityOnline(
        cartId,
        price,
        quantity,
      );
    } catch (e) {
      debugPrint('Error updating cart quantity online: $e');
    } finally {
      _loadingCartIds.remove(cartId);
      if (targetItemId != null) {
        _activeQuantityRequests.remove(targetItemId);
        _loadingItemIds.remove(targetItemId);
      }
      _isLoading = false;
      update();
    }
    return success;
  }

  Future<void> getCartDataOnline() async {
    if (ModuleHelper.getModule() != null ||
        ModuleHelper.getCacheModule() != null) {
      if (_cartDataFuture != null) {
        return _cartDataFuture;
      }
      _cartDataFuture = () async {
        try {
          List<OnlineCartModel>? onlineCartList = await cartServiceInterface
              .getCartDataOnline();
          if (onlineCartList != null) {
            _cartList = [];
            _cartList.addAll(
              cartServiceInterface.formatOnlineCartToLocalCart(
                onlineCartModel: onlineCartList,
              ),
            );
            calculationCart();
          }
          update();
        } finally {
          _cartDataFuture = null;
        }
      }();
      return _cartDataFuture;
    }
  }

  Future<bool> removeCartItemOnline(int cartId, {Item? item}) async {
    int index = _cartList.indexWhere((element) => element.id == cartId);
    CartModel? removedItem;
    if (index != -1) {
      removedItem = _cartList.removeAt(index);
      calculationCart();
      update();
    }

    bool success = await cartServiceInterface.removeCartItemOnline(cartId);
    if (success) {
      if (item != null) {
        Get.find<ItemController>().setExistInCart(item, null, notify: true);
      }
    } else {

      if (removedItem != null && index != -1) {
        _cartList.insert(index, removedItem);
        calculationCart();
        update();
      }
    }
    return success;
  }

  Future<bool> clearCartOnline() async {
    _isLoading = true;
    update();
    bool success = await cartServiceInterface.clearCartOnline();
    if (success) {
      getCartDataOnline();
    }
    _isLoading = false;
    update();
    return success;
  }

  int cartQuantity(int itemId) {
    return cartServiceInterface.cartQuantity(itemId, _cartList);
  }

  String cartVariant(int itemId) {
    return cartServiceInterface.cartVariant(itemId, _cartList);
  }

  void setExpanded(bool setExpand, {bool canUpdate = true}) {
    _isExpanded = setExpand;
    if (canUpdate) {
      update();
    }
  }
}

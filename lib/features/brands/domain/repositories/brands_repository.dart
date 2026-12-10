import 'dart:convert';

import 'package:get/get.dart';
import 'package:friday_sa/api/api_client.dart';
import 'package:friday_sa/api/local_client.dart';
import 'package:friday_sa/common/enums/data_source_enum.dart';
import 'package:friday_sa/features/brands/domain/models/brands_model.dart';
import 'package:friday_sa/features/brands/domain/repositories/brands_repository_interface.dart';
import 'package:friday_sa/features/item/domain/models/item_model.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/util/app_constants.dart';

class BrandsRepository implements BrandsRepositoryInterface {
  BrandsRepository({required this.apiClient});
  final ApiClient apiClient;

  @override
  Future<List<BrandModel>?> getBrandList({
    required DataSourceEnum source,
  }) async {
    List<BrandModel>? brandList;
    String cacheId =
        '${AppConstants.brandListUri}-${Get.find<SplashController>().module?.id ?? 0}';

    switch (source) {
      case DataSourceEnum.client:
        Response response = await apiClient.getData(AppConstants.brandListUri);
        if (response.statusCode == 200) {
          brandList = [];
          response.body.forEach(
            (brand) => brandList!.add(BrandModel.fromJson(brand)),
          );
          LocalClient.organize(
            source,
            cacheId,
            jsonEncode(response.body),
            apiClient.getHeader(),
          );
        }

      case DataSourceEnum.local:
        String? cacheResponseData = await LocalClient.organize(
          source,
          cacheId,
          null,
          null,
        );
        if (cacheResponseData != null) {
          brandList = [];
          jsonDecode(
            cacheResponseData,
          ).forEach((brand) => brandList!.add(BrandModel.fromJson(brand)));
        }
    }

    return brandList;
  }

  @override
  Future<ItemModel?> getBrandItemList({
    required int brandId,
    int? offset,
  }) async {
    ItemModel? brandItemModel;
    Response response = await apiClient.getData(
      '${AppConstants.brandItemUri}/$brandId?offset=$offset&limit=12',
    );
    if (response.statusCode == 200) {
      brandItemModel = ItemModel.fromJson(response.body);
    }
    return brandItemModel;
  }

  @override
  Future add(value) {
    throw UnimplementedError();
  }

  @override
  Future delete(int? id) {
    throw UnimplementedError();
  }

  @override
  Future get(String? id) {
    throw UnimplementedError();
  }

  @override
  Future update(Map<String, dynamic> body, int? id) {
    throw UnimplementedError();
  }

  @override
  Future getList({int? offset}) {
    // TODO: implement getList
    throw UnimplementedError();
  }
}

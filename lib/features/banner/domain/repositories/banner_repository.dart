import 'dart:convert';

import 'package:get/get.dart';
import 'package:friday_sa/api/api_client.dart';
import 'package:friday_sa/api/local_client.dart';
import 'package:friday_sa/common/enums/data_source_enum.dart';
import 'package:friday_sa/features/banner/domain/models/banner_model.dart';
import 'package:friday_sa/features/banner/domain/models/others_banner_model.dart';
import 'package:friday_sa/features/banner/domain/models/promotional_banner_model.dart';
import 'package:friday_sa/features/banner/domain/repositories/banner_repository_interface.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/helper/header_helper.dart';
import 'package:friday_sa/util/app_constants.dart';

class BannerRepository implements BannerRepositoryInterface {
  BannerRepository({required this.apiClient});
  final ApiClient apiClient;

  @override
  Future getList({
    int? offset,
    bool isBanner = false,
    bool isTaxiBanner = false,
    bool isFeaturedBanner = false,
    bool isParcelOtherBanner = false,
    bool isPromotionalBanner = false,
    DataSourceEnum? source,
  }) async {
    if (isBanner) {
      return _getBannerList(source: source ?? DataSourceEnum.client);
    } else if (isTaxiBanner) {
      return _getTaxiBannerList();
    } else if (isFeaturedBanner) {
      return _getFeaturedBannerList();
    } else if (isParcelOtherBanner) {
      return _getParcelOtherBannerList();
    } else if (isPromotionalBanner) {
      return _getPromotionalBannerList();
    }
  }

  Future<BannerModel?> _getBannerList({required DataSourceEnum source}) async {
    BannerModel? bannerModel;
    final int? moduleId = Get.find<SplashController>().module?.id;
    String cacheId = '${AppConstants.bannerUri}-${moduleId ?? 'default'}';

    switch (source) {
      case DataSourceEnum.client:
        Response response = await apiClient.getData(AppConstants.bannerUri);
        if (response.statusCode == 200) {
          bannerModel = BannerModel.fromJson(response.body);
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
          bannerModel = BannerModel.fromJson(jsonDecode(cacheResponseData));
        }
    }

    return bannerModel;
  }

  Future<BannerModel?> _getTaxiBannerList() async {
    BannerModel? bannerModel;
    Response response = await apiClient.getData(AppConstants.taxiBannerUri);
    if (response.statusCode == 200) {
      bannerModel = BannerModel.fromJson(response.body);
    }
    return bannerModel;
  }

  Future<BannerModel?> _getFeaturedBannerList() async {
    BannerModel? bannerModel;
    Response response = await apiClient.getData(
      '${AppConstants.bannerUri}?featured=1',
      headers: HeaderHelper.featuredHeader(),
    );
    if (response.statusCode == 200) {
      bannerModel = BannerModel.fromJson(response.body);
    }
    return bannerModel;
  }

  Future<ParcelOtherBannerModel?> _getParcelOtherBannerList() async {
    ParcelOtherBannerModel? parcelOtherBannerModel;
    Response response = await apiClient.getData(
      AppConstants.parcelOtherBannerUri,
    );
    if (response.statusCode == 200) {
      parcelOtherBannerModel = ParcelOtherBannerModel.fromJson(response.body);
    }
    return parcelOtherBannerModel;
  }

  Future<PromotionalBanner?> _getPromotionalBannerList() async {
    PromotionalBanner? promotionalBanner;
    Response response = await apiClient.getData(
      AppConstants.promotionalBannerUri,
    );
    if (response.statusCode == 200 && response.body is Map) {
      promotionalBanner = PromotionalBanner.fromJson(response.body);
    }
    return promotionalBanner;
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
}

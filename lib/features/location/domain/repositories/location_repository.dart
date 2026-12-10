import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:friday_sa/api/api_client.dart';
import 'package:friday_sa/features/location/domain/models/zone_model.dart';
import 'package:friday_sa/features/location/domain/models/zone_response_model.dart';
import 'package:friday_sa/features/location/domain/repositories/location_repository_interface.dart';
import 'package:friday_sa/util/app_constants.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';

class LocationRepository implements LocationRepositoryInterface {
  LocationRepository({required this.apiClient});
  final ApiClient apiClient;

  @override
  Future<String> getAddressFromGeocode(LatLng latLng) async {
    Response response = await apiClient.getData(
      '${AppConstants.geocodeUri}?lat=${latLng.latitude}&lng=${latLng.longitude}',
      handleError: false,
    );
    String address = 'Unknown Location Found';
    if (response.statusCode == 200 && response.body['status'] == 'OK') {
      address = response.body['results'][0]['formatted_address'].toString();
    } else {
      if (response.statusCode == 1 || response.statusCode == 0) {
        return address;
      }
      String? rawError = response.body is Map
          ? response.body['error_message']
          : null;
      if (rawError != null &&
          (rawError.contains('Billing') ||
              rawError.contains('Google Cloud') ||
              rawError.contains('API key') ||
              rawError.contains('REQUEST_DENIED') ||
              rawError.contains('OVER_QUERY_LIMIT') ||
              rawError.contains('http') ||
              rawError.contains('console.cloud.google.com'))) {
        showCustomSnackBar('unable_to_find_location'.tr);
      } else if (rawError != null && rawError.isNotEmpty) {
        showCustomSnackBar(rawError);
      } else {
        showCustomSnackBar('unable_to_find_location'.tr);
      }
    }
    return address;
  }

  @override
  Future<ZoneResponseModel> getZone(
    String? lat,
    String? lng, {
    bool handleError = false,
  }) async {
    Response response = await apiClient.getData(
      '${AppConstants.zoneUri}?lat=$lat&lng=$lng',
      handleError: handleError,
    );
    if (response.statusCode == 200) {
      ZoneResponseModel responseModel;
      List<int>? zoneIds = ZoneModel.fromJson(response.body).zoneIds;
      List<ZoneData>? zoneData = ZoneModel.fromJson(response.body).zoneData;
      responseModel = ZoneResponseModel(
        true,
        '',
        zoneIds ?? [],
        zoneData ?? [],
        [],
        response.statusCode,
      );
      return responseModel;
    } else {
      return ZoneResponseModel(
        false,
        response.statusText,
        [],
        [],
        [],
        response.statusCode,
      );
    }
  }

  @override
  Future<Response> searchLocation(String text) async {
    return apiClient.getData(
      '${AppConstants.searchLocationUri}?search_text=$text',
    );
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
  Future<Response> get(String? id) async {
    Response response = await apiClient.getData(
      '${AppConstants.placeDetailsUri}?placeid=$id',
    );
    return response;
  }

  @override
  Future getList({int? offset}) {
    throw UnimplementedError();
  }

  @override
  Future update(Map<String, dynamic> body, int? id) {
    throw UnimplementedError();
  }
}

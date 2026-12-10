import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:friday_sa/common/models/response_model.dart';
import 'package:friday_sa/features/review/domain/models/review_body_model.dart';
import 'package:friday_sa/features/review/domain/models/review_model.dart';
import 'package:friday_sa/features/order/domain/models/order_details_model.dart';
import 'package:friday_sa/features/review/domain/services/review_service_interface.dart';

class ReviewController extends GetxController implements GetxService {
  ReviewController({required this.reviewServiceInterface});
  final ReviewServiceInterface reviewServiceInterface;

  List<ReviewModel>? _storeReviewList;
  List<ReviewModel>? get storeReviewList => _storeReviewList;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<int> _ratingList = [];
  List<int> get ratingList => _ratingList;

  List<String> _reviewList = [];
  List<String> get reviewList => _reviewList;

  List<bool> _loadingList = [];
  List<bool> get loadingList => _loadingList;

  List<bool> _submitList = [];
  List<bool> get submitList => _submitList;

  int _deliveryManRating = 0;
  int get deliveryManRating => _deliveryManRating;

  Future<void> getStoreReviewList(String? storeID) async {
    _storeReviewList = null;
    List<ReviewModel>? storeReviewList = await reviewServiceInterface
        .getStoreReviewList(storeID);
    if (storeReviewList != null) {
      _storeReviewList = [];
      _storeReviewList!.addAll(storeReviewList);
    }
    update();
  }

  void initRatingData(List<OrderDetailsModel> orderDetailsList) {
    _ratingList = [];
    _reviewList = [];
    _loadingList = [];
    _submitList = [];
    _deliveryManRating = 0;
    for (var orderDetails in orderDetailsList) {
      _ratingList.add(0);
      _reviewList.add('');
      _loadingList.add(false);
      _submitList.add(false);
      if (kDebugMode) {
        debugPrint(orderDetails.toJson().toString());
      }
    }
  }

  void setRating(int index, int rate) {
    if (_ratingList[index] == rate) {
      _ratingList[index] = 0;
    } else {
      _ratingList[index] = rate;
    }
    update();
  }

  void setReview(int index, String review) {
    _reviewList[index] = review;
  }

  void setDeliveryManRating(int rate) {
    if (_deliveryManRating == rate) {
      _deliveryManRating = 0;
    } else {
      _deliveryManRating = rate;
    }
    update();
  }

  Future<ResponseModel> submitReview(
    int index,
    ReviewBodyModel reviewBody,
  ) async {
    _loadingList[index] = true;
    update();
    ResponseModel responseModel = await reviewServiceInterface.submitReview(
      reviewBody,
    );
    if (responseModel.isSuccess) {
      _submitList[index] = true;
      update();
    }
    _loadingList[index] = false;
    update();
    return responseModel;
  }

  Future<ResponseModel> submitDeliveryManReview(
    ReviewBodyModel reviewBody,
  ) async {
    _isLoading = true;
    update();
    ResponseModel responseModel = await reviewServiceInterface
        .submitDeliveryManReview(reviewBody);
    if (responseModel.isSuccess) {
      _deliveryManRating = 0;
      update();
    }
    _isLoading = false;
    update();
    return responseModel;
  }
}

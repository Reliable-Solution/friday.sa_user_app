import 'package:friday_sa/features/location/controllers/location_controller.dart';
import 'package:friday_sa/features/location/domain/models/prediction_model.dart';
import 'package:friday_sa/features/parcel/controllers/parcel_controller.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationSearchDialogWidget extends StatefulWidget {
  const LocationSearchDialogWidget({
    super.key,
    required this.mapController,
    this.isPickedUp,
    this.isFrom = false,
  });
  final GoogleMapController? mapController;
  final bool? isPickedUp;
  final bool isFrom;

  @override
  State<LocationSearchDialogWidget> createState() => _LocationSearchDialogWidgetState();
}

class _LocationSearchDialogWidgetState extends State<LocationSearchDialogWidget> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 500,
      margin: EdgeInsets.only(
        top: ResponsiveHelper.isDesktop(context) ? 180 : 0,
      ),
      padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
      alignment: Alignment.topCenter,
      child: Material(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
        ),
        child: SizedBox(
          width: ResponsiveHelper.isDesktop(context)
              ? 600
              : Dimensions.webMaxWidth,
          child: TypeAheadField(
            textFieldConfiguration: TextFieldConfiguration(
              controller: _controller,
              textInputAction: TextInputAction.search,
              autofocus: true,
              textCapitalization: TextCapitalization.words,
              keyboardType: TextInputType.streetAddress,
              decoration: InputDecoration(
                hintText: 'search_location'.tr,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    style: BorderStyle.none,
                    width: 0,
                  ),
                ),
                hintStyle: Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontSize: Dimensions.fontSizeDefault,
                  color: Theme.of(context).disabledColor,
                ),
                filled: true,
                fillColor: Theme.of(context).cardColor,
                suffixIcon: IconButton(
                  icon: Icon(Icons.clear, color: Theme.of(context).disabledColor),
                  onPressed: () {
                    if (_controller.text.isNotEmpty) {
                      _controller.clear();
                      setState(() {});
                    } else {
                      Get.back();
                    }
                  },
                ),
              ),
              style: Theme.of(context).textTheme.displayMedium!.copyWith(
                color: Theme.of(context).textTheme.bodyLarge!.color,
                fontSize: Dimensions.fontSizeLarge,
              ),
            ),
            suggestionsCallback: (pattern) async {
              return Get.find<LocationController>().searchLocation(
                context,
                pattern,
              );
            },
            itemBuilder: (context, PredictionModel suggestion) {
              return Padding(
                padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                child: Row(
                  children: [
                    const Icon(Icons.location_on),
                    Expanded(
                      child: Text(
                        suggestion.description!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.displayMedium!
                            .copyWith(
                              color: Theme.of(
                                context,
                              ).textTheme.bodyLarge!.color,
                              fontSize: Dimensions.fontSizeLarge,
                            ),
                      ),
                    ),
                  ],
                ),
              );
            },
            noItemsFoundBuilder: (context) {
              if (_controller.text.trim().isEmpty) {
                return const SizedBox();
              }
              return Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: Dimensions.paddingSizeDefault,
                  horizontal: Dimensions.paddingSizeSmall,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.location_off_outlined,
                      color: Theme.of(context).disabledColor,
                      size: 18,
                    ),
                    const SizedBox(width: Dimensions.paddingSizeSmall),
                    Text(
                      'no_address_found'.tr,
                      style: robotoMedium.copyWith(
                        color: Theme.of(context).disabledColor,
                        fontSize: Dimensions.fontSizeDefault,
                      ),
                    ),
                  ],
                ),
              );
            },
            loadingBuilder: (context) => Padding(
              padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
              child: Center(
                child: SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).primaryColor),
                  ),
                ),
              ),
            ),
            errorBuilder: (context, error) => Padding(
              padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, color: Theme.of(context).colorScheme.error, size: 20),
                  const SizedBox(width: Dimensions.paddingSizeSmall),
                  Flexible(
                    child: Text(
                      'unable_to_find_location'.tr,
                      style: robotoRegular.copyWith(
                        color: Theme.of(context).disabledColor,
                        fontSize: Dimensions.fontSizeDefault,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
            onSuggestionSelected: (PredictionModel suggestion) {
              if (widget.isPickedUp == null) {
                Get.find<LocationController>().setLocation(
                  suggestion.placeId,
                  suggestion.description,
                  widget.mapController,
                );
              } else {
                Get.find<ParcelController>().setLocationFromPlace(
                  suggestion.placeId,
                  suggestion.description,
                  widget.isPickedUp,
                );
              }
              Get.back();
            },
          ),
        ),
      ),
    );
  }
}

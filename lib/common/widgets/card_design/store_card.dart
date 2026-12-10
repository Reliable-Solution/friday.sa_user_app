import 'package:flutter/material.dart';
import 'package:friday_sa/common/widgets/card_design/store_card_with_distance.dart';
import 'package:friday_sa/features/store/domain/models/store_model.dart';

class StoreCard extends StatelessWidget {
  const StoreCard({super.key, required this.store, this.isTopOffers = false});
  final Store store;
  final bool? isTopOffers;

  @override
  Widget build(BuildContext context) {
    return StoreCardWithDistance(
      store: store,
      fromTopOffers: isTopOffers,
    );
  }
}

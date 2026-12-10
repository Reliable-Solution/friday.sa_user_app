import 'dart:developer';
import 'package:get/get.dart';

extension StringExtension on String {
  String toCapitalized() {
    // Handle empty string
    if (isEmpty) {
      return this;
    }
    // Convert first letter to uppercase and join with rest of the string
    return '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  }

  // Optional: Add a method to capitalize first letter of each word
  String toTitleCase() {
    // Handle empty string
    if (isEmpty) {
      return this;
    }
    // Split string into words and capitalize each word
    return split('_').map((word) => word.toCapitalized()).join(' ');
  }

  String get deliveryTimeTr {
    if (isEmpty) return this;
    String result = this;
    if (result.toLowerCase().contains('minutes')) {
      result = result.replaceAll(RegExp(r'minutes', caseSensitive: false), 'minutes'.tr);
    } else if (result.toLowerCase().contains('minute')) {
      result = result.replaceAll(RegExp(r'minute', caseSensitive: false), 'minute'.tr);
    } else if (result.toLowerCase().contains('mins')) {
      result = result.replaceAll(RegExp(r'mins', caseSensitive: false), 'mins'.tr);
    } else if (result.toLowerCase().contains('min')) {
      result = result.replaceAll(RegExp(r'min', caseSensitive: false), 'min'.tr);
    } else if (result.toLowerCase().contains('hours')) {
      result = result.replaceAll(RegExp(r'hours', caseSensitive: false), 'hours'.tr);
    } else if (result.toLowerCase().contains('hour')) {
      result = result.replaceAll(RegExp(r'hour', caseSensitive: false), 'hour'.tr);
    } else if (result.toLowerCase().contains('days')) {
      result = result.replaceAll(RegExp(r'days', caseSensitive: false), 'days'.tr);
    } else if (result.toLowerCase().contains('day')) {
      result = result.replaceAll(RegExp(r'day', caseSensitive: false), 'day'.tr);
    }
    return result;
  }
}

extension Print on dynamic {
  dynamic get print {
    log(toString(), name: 'Friday User');
    return this;
  }

  dynamic printWithName([String? name]) {
    log(toString(), name: name ?? 'Friday User');
    return this;
  }
}

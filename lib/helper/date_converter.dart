import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class DateConverter {
  static String _toEnglishDigits(String input) {
    const arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    for (int i = 0; i < arabic.length; i++) {
      input = input.replaceAll(arabic[i], english[i]);
    }
    return input;
  }

  static String _formatWithLocale(String pattern, DateTime dateTime) {
    return _toEnglishDigits(
      DateFormat(pattern, Get.locale?.languageCode).format(dateTime),
    );
  }

  static String formatDate(DateTime dateTime) {
    return _formatWithLocale('yyyy-MM-dd hh:mm:ss a', dateTime);
  }

  static String dateToTimeOnly(DateTime dateTime) {
    return _formatWithLocale(_timeFormatter(), dateTime);
  }

  static String dateToDateAndTime(DateTime dateTime) {
    return DateFormat('yyyy-MM-dd HH:mm', 'en').format(dateTime);
  }

  static String dateToDateAndTimeAm(DateTime dateTime) {
    return DateFormat('yyyy-MM-dd ${_timeFormatter()}', 'en').format(dateTime);
  }

  static String dateToDate(DateTime dateTime) {
    return DateFormat('yyyy-MM-dd', 'en').format(dateTime);
  }

  static String dateToReadableDate(DateTime dateTime) {
    return _formatWithLocale('dd MMM, yyy', dateTime);
  }

  static String dateTimeStringToDateTime(String dateTime) {
    DateTime d;
    try {
      d = DateFormat('yyyy-MM-dd HH:mm:ss').parse(dateTime);
    } catch (_) {
      d = isoStringToLocalDate(dateTime);
    }
    return _formatWithLocale('dd MMM yyyy,  ${_timeFormatter()}', d);
  }

  static String taxiDateTimeToString(DateTime dateTime) {
    return _formatWithLocale('dd MMM yyyy,  ${_timeFormatter()}', dateTime);
  }

  static String dateTimeStringToUTCTime(String dateTime) {
    return _formatWithLocale(
      'dd MMM yyyy  ${_timeFormatter()}',
      DateFormat('yyyy-MM-ddTHH:mm:ss.SSS').parse(dateTime),
    );
  }

  static String dateTimeStringToDateOnly(String dateTime) {
    return _formatWithLocale(
      'dd MMM yyyy',
      DateFormat('yyyy-MM-dd HH:mm:ss').parse(dateTime),
    );
  }

  static DateTime dateTimeStringToDate(String dateTime) {
    return DateFormat('yyyy-MM-dd HH:mm:ss').parse(dateTime);
  }

  static DateTime isoStringToLocalDate(String dateTime) {
    return DateFormat('yyyy-MM-ddTHH:mm:ss.SSS').parse(dateTime);
  }

  static String isoStringToLocalString(String dateTime) {
    return _formatWithLocale(
      'yyyy-MM-dd HH:mm:ss',
      DateTime.parse(dateTime).toLocal(),
    );
  }

  static String isoStringToReadableString(String dateTime) {
    return _formatWithLocale(
      'dd MMMM, yyyy HH:mm a',
      DateTime.parse(dateTime).toLocal(),
    );
  }

  static String stringToReadableString(String dateTime) {
    return _formatWithLocale(
      'dd MMMM, yyyy',
      DateTime.parse(dateTime).toLocal(),
    );
  }

  static String isoStringToDateTimeString(String dateTime) {
    return _formatWithLocale(
      'dd MMM yyyy  ${_timeFormatter()}',
      isoStringToLocalDate(dateTime),
    );
  }

  static String isoStringToLocalDateOnly(String dateTime) {
    return _formatWithLocale('dd MMM yyyy', isoStringToLocalDate(dateTime));
  }

  static String stringToLocalDateOnly(String dateTime) {
    return _formatWithLocale(
      'dd MMM yyyy',
      DateFormat('yyyy-MM-dd').parse(dateTime),
    );
  }

  static String localDateToIsoString(DateTime dateTime) {
    return DateFormat('yyyy-MM-ddTHH:mm:ss.SSS').format(dateTime);
  }

  static String convertTimeToTime(String time) {
    return _formatWithLocale(_timeFormatter(), DateFormat('HH:mm').parse(time));
  }

  static DateTime convertStringTimeToDate(String time) {
    return DateFormat('HH:mm').parse(time);
  }

  static String convertTimeToTimeDate(DateTime time) {
    return _formatWithLocale('HH:mm', time);
  }

  static bool isAvailable(String? start, String? end, {DateTime? time}) {
    DateTime currentTime;
    if (time != null) {
      currentTime = time;
    } else {
      currentTime = Get.find<SplashController>().currentTime;
    }
    DateTime start0 = start != null
        ? DateFormat('HH:mm').parse(start)
        : DateTime(currentTime.year);
    DateTime end0 = end != null
        ? DateFormat('HH:mm').parse(end)
        : DateTime(
            currentTime.year,
            currentTime.month,
            currentTime.day,
            23,
            59,
            59,
          );
    DateTime startTime = DateTime(
      currentTime.year,
      currentTime.month,
      currentTime.day,
      start0.hour,
      start0.minute,
      start0.second,
    );
    DateTime endTime = DateTime(
      currentTime.year,
      currentTime.month,
      currentTime.day,
      end0.hour,
      end0.minute,
      end0.second,
    );
    if (endTime.isBefore(startTime)) {
      if (currentTime.isBefore(startTime) && currentTime.isBefore(endTime)) {
        startTime = startTime.add(const Duration(days: -1));
      } else {
        endTime = endTime.add(const Duration(days: 1));
      }
    }
    return currentTime.isAfter(startTime) && currentTime.isBefore(endTime);
  }

  static String _timeFormatter() {
    return Get.find<SplashController>().configModel?.timeformat == '24'
        ? 'HH:mm'
        : 'hh:mm a';
  }

  static String convertFromMinute(int minMinute, int maxMinute) {
    int firstValue = minMinute;
    int secondValue = maxMinute;
    String type = 'min';
    if (minMinute >= 525600) {
      firstValue = (minMinute / 525600).floor();
      secondValue = (maxMinute / 525600).floor();
      type = 'year';
    } else if (minMinute >= 43200) {
      firstValue = (minMinute / 43200).floor();
      secondValue = (maxMinute / 43200).floor();
      type = 'month';
    } else if (minMinute >= 10080) {
      firstValue = (minMinute / 10080).floor();
      secondValue = (maxMinute / 10080).floor();
      type = 'week';
    } else if (minMinute >= 1440) {
      firstValue = (minMinute / 1440).floor();
      secondValue = (maxMinute / 1440).floor();
      type = 'day';
    } else if (minMinute >= 60) {
      firstValue = (minMinute / 60).floor();
      secondValue = (maxMinute / 60).floor();
      type = 'hour';
    }
    return '$firstValue-$secondValue ${type.tr}';
  }

  static String localDateToIsoStringAMPM(DateTime dateTime) {
    return _formatWithLocale(
      '${_timeFormatter()} | d-MMM-yyyy ',
      dateTime.toLocal(),
    );
  }

  static bool isBeforeTime(String? dateTime) {
    if (dateTime == null) {
      return false;
    }
    DateTime scheduleTime = dateTimeStringToDate(dateTime);
    return scheduleTime.isBefore(DateTime.now());
  }

  static int differenceInMinute(
    String? deliveryTime,
    String? orderTime,
    int? processingTime,
    String? scheduleAt,
  ) {
    // 'min', 'hours', 'days'
    int minTime = processingTime ?? 0;
    if (deliveryTime != null &&
        deliveryTime.isNotEmpty &&
        processingTime == null) {
      try {
        List<String> timeList = deliveryTime.split('-'); // ['15', '20']
        minTime = int.parse(timeList[0]);
      } catch (_) {}
    }
    DateTime deliveryTime0 = dateTimeStringToDate(
      scheduleAt ?? orderTime!,
    ).add(Duration(minutes: minTime));
    return deliveryTime0.difference(DateTime.now()).inMinutes;
  }

  static String containTAndZToUTCFormat(String time) {
    var newTime = '${time.substring(0, 10)} ${time.substring(11, 23)}';
    return _formatWithLocale(
      'dd MMM, yyyy',
      DateFormat('yyyy-MM-dd HH:mm:ss').parse(newTime),
    );

    // return DateFormat('${_timeFormatter()} | d-MMM-yyyy ').format(dateTime.toLocal());
  }

  static String convertTodayYesterdayFormat(String createdAt) {
    final now = DateTime.now();
    final createdAtDate = DateTime.parse(createdAt).toLocal();

    if (createdAtDate.year == now.year &&
        createdAtDate.month == now.month &&
        createdAtDate.day == now.day) {
      return '${'today'.tr}, ${_toEnglishDigits(DateFormat.jm(Get.locale?.languageCode).format(createdAtDate))}';
    } else if (createdAtDate.year == now.year &&
        createdAtDate.month == now.month &&
        createdAtDate.day == now.day - 1) {
      return '${'yesterday'.tr}, ${_toEnglishDigits(DateFormat.jm(Get.locale?.languageCode).format(createdAtDate))}';
    } else {
      return DateConverter.localDateToIsoStringAMPM(createdAtDate);
    }
  }

  static String convertOnlyTodayTime(String createdAt) {
    final now = DateTime.now();
    final createdAtDate = DateTime.parse(createdAt).toLocal();

    if (createdAtDate.year == now.year &&
        createdAtDate.month == now.month &&
        createdAtDate.day == now.day) {
      return _formatWithLocale('h:mm a', createdAtDate);
    } else {
      return DateConverter.localDateToIsoStringAMPM(createdAtDate);
    }
  }

  static String convertRestaurantOpenTime(String time) {
    return _formatWithLocale(
      'hh:mm a',
      DateFormat('HH:mm:ss').parse(time).toLocal(),
    );
  }

  static String dateTimeStringToFormattedTime(String dateTime) {
    return _formatWithLocale(
      _timeFormatter(),
      DateFormat('yyyy-MM-dd HH:mm:ss').parse(dateTime),
    );
  }

  static DateTime formattingTripDateTime(
    DateTime pickedTime,
    DateTime pickedDate,
  ) {
    return DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );
  }

  static bool isSameDate(DateTime pickedTime) {
    return pickedTime.year == DateTime.now().year &&
        pickedTime.month == DateTime.now().month &&
        pickedTime.day == DateTime.now().day &&
        pickedTime.hour == DateTime.now().hour &&
        pickedTime.minute == DateTime.now().minute;
  }

  static bool isAfterCurrentDateTime(DateTime pickedTime) {
    DateTime pick = DateTime(
      pickedTime.year,
      pickedTime.month,
      pickedTime.day,
      pickedTime.hour,
      pickedTime.minute,
    );
    DateTime current = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
      DateTime.now().hour,
      DateTime.now().minute,
    );
    return pick.isAfter(current);
  }

  static int durationFromNow(String time) {
    DateTime parsedTime = DateTime.parse(time);
    return parsedTime.difference(DateTime.now()).inMinutes;
  }
}

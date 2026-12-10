import 'package:friday_sa/features/notification/domain/models/notification_model.dart';
import 'package:friday_sa/helper/date_converter.dart';
import 'package:get/get.dart';
import 'package:friday_sa/features/notification/domain/service/notification_service_interface.dart';

class NotificationController extends GetxController implements GetxService {
  NotificationController({required this.notificationServiceInterface});
  final NotificationServiceInterface notificationServiceInterface;

  List<NotificationModel>? _notificationList;
  List<NotificationModel>? get notificationList => _notificationList;

  bool _hasNotification = false;
  bool get hasNotification => _hasNotification;

  Future<int> getNotificationList(bool reload) async {
    if (_notificationList == null || reload) {
      List<NotificationModel>? notificationList =
          await notificationServiceInterface.getNotificationList();
      if (notificationList != null) {
        _notificationList = [];
        _notificationList!.addAll(notificationList);
        _notificationList!.sort((a, b) {
          return DateConverter.isoStringToLocalDate(
            a.updatedAt!,
          ).compareTo(DateConverter.isoStringToLocalDate(b.updatedAt!));
        });
        Iterable iterable = _notificationList!.reversed;
        _notificationList = iterable.toList() as List<NotificationModel>?;
        _hasNotification =
            _notificationList!.length != getSeenNotificationCount();
      }
      update();
    }
    return _notificationList?.length ?? 0;
  }

  void saveSeenNotificationCount(int count) {
    notificationServiceInterface.saveSeenNotificationCount(count);
  }

  int? getSeenNotificationCount() {
    return notificationServiceInterface.getSeenNotificationCount();
  }

  void clearNotification() {
    _notificationList = null;
  }

  List<int>? getSeenNotificationIdList() {
    return notificationServiceInterface.getNotificationIdList();
  }

  void addSeenNotificationId(int id) {
    List<int> idList = [];
    idList.addAll(notificationServiceInterface.getNotificationIdList());
    if (!idList.contains(id)) {
      idList.add(id);
    }
    notificationServiceInterface.addSeenNotificationIdList(idList);
    update();
  }

  bool hasUnreadNotification() {
    if (_notificationList == null || _notificationList!.isEmpty) return false;
    final List<int> seenIds = notificationServiceInterface
        .getNotificationIdList();
    return _notificationList!.any(
      (n) => n.id != null && !seenIds.contains(n.id),
    );
  }

  int getUnreadNotificationCount() {
    if (_notificationList == null || _notificationList!.isEmpty) return 0;
    final List<int> seenIds = notificationServiceInterface
        .getNotificationIdList();
    return _notificationList!
        .where((n) => n.id != null && !seenIds.contains(n.id))
        .length;
  }

  void markAllAsRead() {
    if (_notificationList != null && _notificationList!.isNotEmpty) {
      List<int> idList = [];
      idList.addAll(notificationServiceInterface.getNotificationIdList());
      for (var notification in _notificationList!) {
        if (notification.id != null && !idList.contains(notification.id)) {
          idList.add(notification.id!);
        }
      }
      notificationServiceInterface.addSeenNotificationIdList(idList);
      saveSeenNotificationCount(_notificationList!.length);
      _hasNotification = false;
      update();
    }
  }
}

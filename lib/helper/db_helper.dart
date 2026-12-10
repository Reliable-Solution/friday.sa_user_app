import 'package:flutter/foundation.dart';
import 'package:friday_sa/local/cache_response.dart';

final database = AppDatabase();

class DbHelper {
  static Future<void> _writeQueue = Future.value();

  static Future<void> insertOrUpdate({
    required String id,
    required CacheResponseCompanion data,
  }) {
    _writeQueue = _writeQueue.then((_) async {
      try {
        await database.insertCacheResponse(data);
      } catch (e) {
        if (kDebugMode) {
          debugPrint('⚠️ [DbHelper] insertOrUpdate safe error: $e');
        }
      }
    }).catchError((_) {});
    return _writeQueue;
  }
}

import 'review_storage_stub.dart' if (dart.library.html) 'review_storage_web.dart';

abstract final class ReviewStorage {
  static String? read(String key) => reviewStorageRead(key);

  static void write(String key, String value) => reviewStorageWrite(key, value);
}
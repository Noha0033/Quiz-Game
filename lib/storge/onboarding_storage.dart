import 'package:get_storage/get_storage.dart';

class OnBoardingStorage {
  static final GetStorage _box = GetStorage();
  static const String _key = 'onboarding_seen';

  /// هل شاهد الـ Onboarding؟
  static bool isSeen() {
    return _box.read(_key) ?? false;
  }

  /// حفظ أنه شاهده
  static void setSeen() {
    _box.write(_key, true);
  }

  /// (اختياري) لإعادة إظهاره
  static void clear() {
    _box.remove(_key);
  }
}

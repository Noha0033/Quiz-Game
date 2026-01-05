import 'package:flutter/foundation.dart';

/// واجهة مجردة لواجهة ViewModel الخاصة بالتنقل
abstract class INavigationViewModel {
  ValueListenable<int> get selectedIndex;
  void setIndex(int index);
}

/// تنفيذ بسيط لـ ViewModel يحافظ على الفهرس الحالي
class BottomNavViewModel implements INavigationViewModel {
  final ValueNotifier<int> _selectedIndex;

  BottomNavViewModel({int initialIndex = 2}) : _selectedIndex = ValueNotifier<int>(initialIndex);

  @override
  ValueListenable<int> get selectedIndex => _selectedIndex;

  @override
  void setIndex(int index) {
    if (index == _selectedIndex.value) return;
    _selectedIndex.value = index;
  }

  void dispose() {
    _selectedIndex.dispose();
  }
}
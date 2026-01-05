import 'dart:async';
import 'dart:ui';

typedef TimeCallback = void Function(Duration remaining);

/// خدمة بسيطة للعداد التنازلي. مفصولة كوحدة مستقلة (Single Responsibility).
class CountdownService {
  Timer? _timer;

  void start(Duration initial, TimeCallback onTick, {VoidCallback? onComplete}) {
    Duration remaining = initial;
    _timer?.cancel();
    onTick(remaining);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (remaining.inSeconds <= 0) {
        t.cancel();
        onComplete?.call();
      } else {
        remaining = remaining - const Duration(seconds: 1);
        onTick(remaining);
      }
    });
  }

  void stop() {
    _timer?.cancel();
  }

  void dispose() {
    _timer?.cancel();
  }
}
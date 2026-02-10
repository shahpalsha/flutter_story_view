import 'dart:async';

class StoryController {

  Timer? _timer;
  VoidCallback? onComplete;

  void start(Duration duration, VoidCallback callback) {
    _timer?.cancel();
    onComplete = callback;

    _timer = Timer(duration, () {
      onComplete?.call();
    });
  }

  void stop() {
    _timer?.cancel();
  }

  void dispose() {
    _timer?.cancel();
  }
}

typedef VoidCallback = void Function();

import 'dart:async';

typedef StoryCallback = void Function();

class StoryTimer {
  Timer? _timer;
  Duration _remaining = Duration.zero;
  DateTime? _startTime;

  bool _isPaused = false;

  /// start timer
  void start(Duration duration, StoryCallback onComplete) {
    cancel();

    _remaining = duration;
    _startTime = DateTime.now();
    _isPaused = false;

    _timer = Timer(_remaining, onComplete);
  }

  /// pause story (user long press)
  void pause() {
    if (_timer == null || _isPaused) return;

    _timer!.cancel();

    final elapsed = DateTime.now().difference(_startTime!);
    _remaining -= elapsed;

    _isPaused = true;
  }

  /// resume story
  void resume(StoryCallback onComplete) {
    if (!_isPaused) return;

    _startTime = DateTime.now();
    _timer = Timer(_remaining, onComplete);

    _isPaused = false;
  }

  /// cancel completely
  void cancel() {
    _timer?.cancel();
    _timer = null;
  }

  void dispose() {
    cancel();
  }
}

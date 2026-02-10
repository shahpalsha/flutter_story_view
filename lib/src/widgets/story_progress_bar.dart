import 'package:flutter/material.dart';

class StoryProgressBar extends StatefulWidget {
  final Duration duration;
  final VoidCallback onComplete;

  const StoryProgressBar({
    super.key,
    required this.duration,
    required this.onComplete,
  });

  @override
  State<StoryProgressBar> createState() => _StoryProgressBarState();
}

class _StoryProgressBarState extends State<StoryProgressBar>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _controller.forward();

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onComplete();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return LinearProgressIndicator(
      value: _controller.value,
      backgroundColor: Colors.white24,
      valueColor: AlwaysStoppedAnimation(Colors.white),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

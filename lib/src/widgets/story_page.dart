import 'package:flutter/material.dart';
import '../models/story_user.dart';
import '../utils/story_timer.dart';
import 'story_progress_bar.dart';

class StoryPage extends StatefulWidget {
  final StoryUser user;

  const StoryPage({super.key, required this.user});

  @override
  State<StoryPage> createState() => _StoryPageState();
}

class _StoryPageState extends State<StoryPage> {

  final StoryTimer _timer = StoryTimer();

  int currentIndex = 0;

  void startStory() {
    final story = widget.user.stories[currentIndex];

    _timer.start(story.duration, nextStory);
  }

  void nextStory() {
    if (!mounted) return;

    if (currentIndex < widget.user.stories.length - 1) {
      setState(() {
        currentIndex++;
      });
      startStory();
    } else {
      Navigator.pop(context);
    }
  }

  void previousStory() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
      });
      startStory();
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      startStory();
    });
  }

  @override
  void dispose() {
    _timer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final story = widget.user.stories[currentIndex];

    return GestureDetector(

      /// HOLD TO PAUSE
      onLongPressStart: (_) => _timer.pause(),
      onLongPressEnd: (_) => _timer.resume(nextStory),

      child: Stack(
        children: [

          /// STORY IMAGE
          Positioned.fill(
            child: Image.network(
              story.mediaUrl,
              fit: BoxFit.cover,
            ),
          ),

          /// PROGRESS BAR
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: StoryProgressBar(
                key: ValueKey(currentIndex),
                duration: story.duration,
                onComplete: nextStory,
              ),
            ),
          ),

          /// TAP LEFT RIGHT NAVIGATION
          Row(
            children: [
              Expanded(
                child: GestureDetector(onTap: previousStory),
              ),
              Expanded(
                child: GestureDetector(onTap: nextStory),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

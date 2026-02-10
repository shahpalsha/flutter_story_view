import 'package:flutter/material.dart';
import '../data/static_users.dart';
import '../controller/seen_story_controller.dart';
import 'story_page.dart';

class StoryViewer extends StatefulWidget {
  final int initialIndex;

  const StoryViewer({super.key, required this.initialIndex});

  @override
  State<StoryViewer> createState() => _StoryViewerState();
}

class _StoryViewerState extends State<StoryViewer> {

  late PageController _controller;

  @override
  void initState() {
    super.initState();

    _controller = PageController(initialPage: widget.initialIndex);

    /// MARK FIRST USER AS SEEN
    final user = StaticUsers.users[widget.initialIndex];
    SeenStoryController.markSeen(user.username);
  }

  @override
  Widget build(BuildContext context) {
    final users = StaticUsers.users;

    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        controller: _controller,
        itemCount: users.length,
        onPageChanged: (index) {
          /// MARK EVERY PAGE VIEWED USER AS SEEN
          SeenStoryController.markSeen(users[index].username);
        },
        itemBuilder: (_, index) {
          return StoryPage(user: users[index]);
        },
      ),
    );
  }
}

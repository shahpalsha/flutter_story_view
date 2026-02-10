import 'package:flutter/material.dart';
import '../data/static_users.dart';
import '../controller/seen_story_controller.dart';
import 'story_viewer.dart';

class StoryAvatarList extends StatelessWidget {

  const StoryAvatarList({super.key});

  @override
  Widget build(BuildContext context) {
    final users = StaticUsers.users;

    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: users.length,
        itemBuilder: (context, index) {

          final user = users[index];
          final isSeen = SeenStoryController.isSeen(user.username);

          return GestureDetector(
            onTap: () async {

              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => StoryViewer(initialIndex: index),
                ),
              );

              // rebuild after returning
              (context as Element).markNeedsBuild();
            },
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [

                  /// STORY RING
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,

                      /// Seen = grey
                      /// Unseen = gradient
                      gradient: isSeen
                          ? null
                          : const LinearGradient(
                        colors: [
                          Color(0xFFFFA000),
                          Color(0xFFE91E63),
                          Color(0xFF9C27B0),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      color: isSeen ? Colors.grey : null,
                    ),
                    child: CircleAvatar(
                      radius: 28,
                      backgroundImage: NetworkImage(user.profileUrl),
                    ),
                  ),

                  const SizedBox(height: 5),
                  Text(
                    user.username,
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

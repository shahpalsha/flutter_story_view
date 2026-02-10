import '../models/story_user.dart';
import '../models/story_item.dart';

class StaticUsers {

  static List<StoryUser> users = [
    StoryUser(
      username: "Rahul",
      profileUrl: "https://i.pravatar.cc/150?img=1",
      stories: [
        StoryItem(
          mediaUrl: "https://picsum.photos/400/700?1",
        ),
        StoryItem(
          mediaUrl: "https://picsum.photos/400/700?2",
        ),
      ],
    ),

    StoryUser(
      username: "Priya",
      profileUrl: "https://i.pravatar.cc/150?img=5",
      stories: [
        StoryItem(
          mediaUrl: "https://picsum.photos/400/700?3",
        ),
      ],
    ),

    StoryUser(
      username: "Amit",
      profileUrl: "https://i.pravatar.cc/150?img=8",
      stories: [
        StoryItem(
          mediaUrl: "https://picsum.photos/400/700?4",
        ),
        StoryItem(
          mediaUrl: "https://picsum.photos/400/700?5",
        ),
        StoryItem(
          mediaUrl: "https://picsum.photos/400/700?6",
        ),
      ],
    ),
  ];
}

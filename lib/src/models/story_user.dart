import 'story_item.dart';

class StoryUser {
  final String username;
  final String profileUrl;
  final List<StoryItem> stories;

  StoryUser({
    required this.username,
    required this.profileUrl,
    required this.stories,
  });
}

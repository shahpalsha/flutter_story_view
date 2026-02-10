class SeenStoryController {

  static final Set<String> _seenUsers = {};

  /// mark user as seen
  static void markSeen(String username) {
    _seenUsers.add(username);
  }

  /// check seen
  static bool isSeen(String username) {
    return _seenUsers.contains(username);
  }

  /// reset (optional future use)
  static void clear() {
    _seenUsers.clear();
  }
}

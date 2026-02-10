import 'package:flutter/material.dart';

class StoryItem {
  final String mediaUrl;
  final Duration duration;
  final StoryType type;

  StoryItem({
    required this.mediaUrl,
    this.duration = const Duration(seconds: 5),
    this.type = StoryType.image,
  });
}

enum StoryType {
  image,
  text,
}

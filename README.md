# 📸 Flutter Story View

Flutter Story View is a reusable Flutter library that provides a complete Instagram / WhatsApp style story (status) system.

It displays user avatars in a horizontal list and opens a fullscreen story viewer when tapped.  
Stories automatically play with a timer, include navigation controls, and support seen/unseen indicators — all without needing a backend or database.

The package ships with built-in static users and stories so developers can instantly use and test it.

------------------------------

## ✨ Feature Preview

- 👤 Default static users (no setup required)
- 🖼️ Image story support
- ⏱️ Auto story playback
- ▶️ Auto next story
- 👆 Tap right → next story
- 👈 Tap left → previous story
- ✋ Hold to pause story
- 🔁 Release to resume
- 🔵 Seen / Unseen ring indicator
- 📱 Fullscreen immersive viewer
- 🧩 Plug & play widget
- 🚫 No API / No Firebase required
- 
---------------------------

## Preview


https://github.com/user-attachments/assets/55b03390-4d25-4dc4-9fc9-862f8ef5a4e7

---------------------------

📦 Installation

Add this to your pubspec.yaml:
```
dependencies:
  flutter_story_view:
    git:
      url: https://github.com/Excelsior-Technologies-Community/flutter_story_view/tree/stage
```
then run:
```
flutter pub get
```

-----------------------------------------

🗂️ File Structure
```
flutter_story_view/
│
├─ lib/
│   ├─ flutter_story_view.dart
│   │        # Public export file (import this in apps)
│   │
│   └─ src/
│       ├─ models/
│       │    ├─ story_user.dart      # User model
│       │    └─ story_item.dart      # Single story model
│       │
│       ├─ data/
│       │    └─ static_users.dart    # Default demo users & stories
│       │
│       ├─ controller/
│       │    ├─ story_controller.dart        # Story navigation logic
│       │    └─ seen_story_controller.dart   # Seen/unseen tracking
│       │
│       ├─ utils/
│       │    └─ story_timer.dart     # Story auto-play timer
│       │
│       └─ widgets/
│            ├─ story_avatar_list.dart   # Avatar status row
│            ├─ story_viewer.dart        # Fullscreen viewer
│            ├─ story_page.dart          # Plays user stories
│            └─ story_progress_bar.dart  # Top progress indicator
│
├─ example/
│   └─ main.dart        # Example usage
│
├─ pubspec.yaml         # Package configuration
├─ README.md            # Documentation
└─ LICENSE              # MIT License

```

----------------

🧩 StoryAvatarList Properties

| Property                  | Type    | Required | Default        | Description                      |
| ------------------------- | ------- | -------- | -------------- | -------------------------------- |
| `initialIndex`            | `int`   | ✔        | —              | Which user's story to open first |
| `backgroundColor`         | `Color` | ❌        | `Colors.black` | Story viewer background          |
| `progressColor`           | `Color` | ❌        | `Colors.white` | Progress bar color               |
| `progressBackgroundColor` | `Color` | ❌        | `white24`      | Progress bar background          |
| `closeOnLastStory`        | `bool`  | ❌        | `true`         | Auto close after last story      |
| `enableHoldPause`         | `bool`  | ❌        | `true`         | Allow hold-to-pause feature      |

----------------

🖼️ StoryItem Properties

| Property   | Type        | Required | Default           | Description              |
| ---------- | ----------- | -------- | ----------------- | ------------------------ |
| `mediaUrl` | `String`    | ✔        | —                 | Image URL of story       |
| `duration` | `Duration`  | ❌        | `5 seconds`       | How long the story shows |
| `type`     | `StoryType` | ❌        | `StoryType.image` | Story media type         |


-------------------

👤 StoryUser Properties

| Property     | Type              | Required | Default | Description          |
| ------------ | ----------------- | -------- | ------- | -------------------- |
| `username`   | `String`          | ✔        | —       | Display name of user |
| `profileUrl` | `String`          | ✔        | —       | Avatar image URL     |
| `stories`    | `List<StoryItem>` | ✔        | —       | User's stories list  |

--------------------

🚀 Usage

Just import:
```
import 'package:flutter_story_view/flutter_story_view.dart';
```
Then add in your UI:
```
class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Story View")),
      body: const StoryAvatarList(),
    );
  }
}
```

------

📄 License
```
MIT License

Copyright (c) 2026

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the “Software”), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software...
```

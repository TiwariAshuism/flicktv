

👉 [Download Here](https://drive.google.com/file/d/1fgn2L95zL7d2ile-QOj-jbUEuS328AX9/view?usp=sharing)


# FlickTV - OTT App Prototype

A Netflix-style video streaming app built with Flutter for Android. Features a home page with horizontal carousels and a vertical swipe video player similar to TikTok/Reels.

## Features

- **Home Page**: Netflix-style UI with multiple horizontal scrolling carousels
- **Video Player**: Full-screen player with vertical swipe navigation (reels-style)
- **Clean Architecture**: Built with Flutter BLoC pattern and dependency injection
- **Portrait Only**: Optimized for vertical viewing experience

## Tech Stack

- Flutter 3.x
- Flutter BLoC for state management
- Better Player for video playback
- Clean Architecture with dependency injection
- Local JSON data source

## How to Run

1. Make sure you have Flutter installed
2. Clone this repository
3. Run the following commands:

```bash
flutter pub get
flutter run
```

## Project Structure

```
lib/
├── core/                 # Core utilities and DI
├── features/
│   ├── home/            # Home page feature
│   └── video_player/    # Video player feature
└── main.dart
```

## Assignment Details

This is a Flutter developer assignment showcasing:
- Netflix-style browsable interface
- Vertical video player with swipe navigation
- Clean code architecture
- Portrait-only Android app

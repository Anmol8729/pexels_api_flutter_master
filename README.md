# Pexels API Flutter Wallpaper App

A Flutter app that loads curated wallpaper images from the Pexels API and lets you view them in full-screen mode.

## 🚀 Features

- Fetches curated images from the Pexels API
- Displays images in a responsive grid layout
- Supports loading more images on demand
- Opens full-screen view with zoom support
- Includes a cache layer for downloaded images

## ▶️ Quick Start

1. Install Flutter dependencies:

```bash
flutter pub get
```

2. Run the app on your connected device or emulator:

```bash
flutter run
```

3. If you want to run the app in release mode:

```bash
flutter run --release
```

## 🔧 API Key Setup

This project uses the Pexels API to fetch wallpaper images. Your API key is stored in `lib/wallpaper.dart`.

Open `lib/wallpaper.dart` and update the `Authorization` header values with your Pexels API key:

```dart
headers: {
  'Authorization': 'YOUR_PEXELS_API_KEY',
},
```

> Tip: Keep your API key private and do not commit it to public repositories.

## 🧪 How to Use

- Tap an image tile to open it in full-screen view.
- Tap the back button to return to the grid.
- Tap the floating action button or "Load More" button to fetch the next page of wallpapers.

## 📁 Important Files

- `lib/main.dart` — App entry point
- `lib/wallpaper.dart` — Wallpaper grid screen and API fetching logic
- `lib/fullscreen.dart` — Full-screen image viewer
- `pubspec.yaml` — Project dependencies

## ✅ Project Status

- `lib/wallpaper.dart` and `lib/fullscreen.dart` are static-analysis clean
- Dependencies are configured and installable via `flutter pub get`

## 💡 Notes

- The app currently caches images using `cached_network_image`
- The full-screen viewer uses `photo_view` for pinch/zoom support

## 📌 Want to Improve It?

- Add image search functionality
- Add favorites or save wallpaper support
- Add a settings screen with theme and page size controls
- Add error handling and offline support

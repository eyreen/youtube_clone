// ============================================================================
// YOUTUBE CLONE - MAIN.DART
// ============================================================================
// TODO: Import necessary packages
// - Import material.dart from Flutter
// - Import supabase_flutter package for backend
// - Import your custom screens (home, search, library, video_player, etc.)
// - Import supabase_config.dart

import 'package:flutter/material.dart';

// TODO: Add async main() function
// HINT: Use WidgetsFlutterBinding.ensureInitialized() before Supabase.initialize()
// HINT: Initialize Supabase with URL and anonKey from SupabaseConfig
void main() {
  runApp(const YouTubeCloneApp());
}

// ============================================================================
// ROOT APP WIDGET
// ============================================================================
// TODO: Create StatelessWidget called YouTubeCloneApp
// - Return MaterialApp with:
//   - title: 'YouTube Clone'
//   - debugShowCheckedModeBanner: false
//   - theme: ThemeData with dark theme (YouTube uses dark mode)
//     - brightness: Brightness.dark
//     - primaryColor: Colors.red (YouTube red)
//     - scaffoldBackgroundColor: Colors.black
// - home: MainScreen()
class YouTubeCloneApp extends StatelessWidget {
  const YouTubeCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'YouTube Clone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        primaryColor: Colors.red,
        scaffoldBackgroundColor: Colors.black,
      ),
      // TODO: Replace with MainScreen() after creating it
      home: const Scaffold(
        body: Center(
          child: Text('YouTube Clone - Start Building!'),
        ),
      ),
    );
  }
}

// ============================================================================
// MAIN SCREEN WITH BOTTOM NAVIGATION
// ============================================================================
// TODO: Create StatefulWidget called MainScreen
// - Manage _currentIndex (0 = Home, 1 = Shorts, 2 = Upload, 3 = Subscriptions, 4 = Library)
// - Create List<Widget> _screens with:
//   - HomeScreen()
//   - ShortsScreen()
//   - UploadScreen() (placeholder for now)
//   - SubscriptionsScreen()
//   - LibraryScreen()
// - Return Scaffold with:
//   - body: _screens[_currentIndex]
//   - bottomNavigationBar: BottomNavigationBar with 5 tabs:
//     1. Home (Icons.home)
//     2. Shorts (Icons.play_arrow)
//     3. Upload (Icons.add_circle)
//     4. Subscriptions (Icons.subscriptions)
//     5. Library (Icons.video_library)

// ============================================================================
// LEARNING OBJECTIVES:
// ============================================================================
// 1. Set up Supabase for backend (videos, comments, users)
// 2. Create video player with controls
// 3. Build video feed with thumbnails
// 4. Implement comments section with nested replies
// 5. Add channel pages with subscribe button
// 6. Create search functionality
// 7. Build "Shorts" section (vertical video player)
// 8. Add video upload placeholder
//
// SUPABASE TABLES NEEDED:
// - videos (id, title, description, thumbnail_url, video_url, channel_id, views, created_at)
// - channels (id, name, profile_image, subscribers, description)
// - comments (id, video_id, user_id, text, parent_comment_id, likes, created_at)
// - subscriptions (id, user_id, channel_id, created_at)
//
// KEY WIDGETS TO LEARN:
// - Video player (video_player package)
// - TabBarView (for Home/Trending/Subscriptions tabs)
// - SliverAppBar (for collapsing video player)
// - Comments with nested replies (recursive widgets)
// ============================================================================

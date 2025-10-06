// ============================================================================
// HOME SCREEN - Main video feed
// ============================================================================
// TODO: Import necessary packages
// - Import material.dart
// - Import Video model
// - Import VideoCard widget (you'll create this)
// - Import Supabase client

import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // TODO: Add state variables
  // - List<Video> _videos = []
  // - bool _isLoading = true

  @override
  void initState() {
    super.initState();
    // TODO: Call _fetchVideos() when screen loads
  }

  // TODO: Create _fetchVideos() method
  // WHAT IT DOES: Fetch videos from Supabase database
  // STEPS:
  // 1. Set _isLoading = true
  // 2. Query Supabase:
  //    final response = await Supabase.instance.client
  //      .from('videos')
  //      .select('*, channels(*)')  // Join with channels table
  //      .order('created_at', ascending: false)
  //      .limit(20);
  // 3. Map response to List<Video> using Video.fromJson()
  // 4. setState to update _videos and set _isLoading = false
  // 5. Handle errors with try-catch

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // TODO: Create app bar
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Image.asset(
          'assets/youtube_logo.png', // TODO: Add YouTube logo to assets
          height: 25,
        ),
        actions: [
          // TODO: Add action buttons
          // - IconButton with Icons.cast (Chromecast)
          // - IconButton with Icons.notifications_outlined (Notifications)
          // - IconButton with Icons.search (Search)
        ],
      ),

      // TODO: Build body
      // IF _isLoading is true: Show CircularProgressIndicator
      // ELSE IF _videos is empty: Show "No videos found" message
      // ELSE: Show ListView.builder with VideoCard widgets
      //
      // body: _isLoading
      //   ? Center(child: CircularProgressIndicator())
      //   : _videos.isEmpty
      //     ? Center(child: Text('No videos found'))
      //     : ListView.builder(
      //         itemCount: _videos.length,
      //         itemBuilder: (context, index) {
      //           return VideoCard(video: _videos[index]);
      //         },
      //       ),

      body: const Center(
        child: Text(
          'Home Screen - Video Feed Goes Here',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}

// ============================================================================
// LEARNING OBJECTIVES:
// ============================================================================
// 1. Fetch data from Supabase with table joins
// 2. Display list of items with ListView.builder
// 3. Handle loading and empty states
// 4. Pass data to custom widgets (VideoCard)
// 5. Implement pull-to-refresh functionality
//
// NEXT STEPS:
// 1. Create VideoCard widget to display each video
// 2. Add navigation to VideoPlayerScreen on tap
// 3. Implement TabBar for (Home / Trending / Subscriptions)
// ============================================================================

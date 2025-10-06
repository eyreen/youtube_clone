// ============================================================================
// VIDEO CARD WIDGET - Displays a video in the feed
// ============================================================================
// TODO: Import necessary packages
// - Import material.dart
// - Import Video model
// - Import VideoPlayerScreen for navigation

import 'package:flutter/material.dart';

class VideoCard extends StatelessWidget {
  // TODO: Add required property: final Video video;
  const VideoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // TODO: Add onTap to navigate to VideoPlayerScreen
      // Navigator.push(context, MaterialPageRoute(
      //   builder: (context) => VideoPlayerScreen(video: video),
      // ));

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ============================================================
          // VIDEO THUMBNAIL SECTION
          // ============================================================
          // TODO: Create thumbnail with duration overlay
          Stack(
            children: [
              // TODO: Video thumbnail
              // Image.network(
              //   video.thumbnailUrl,
              //   width: double.infinity,
              //   height: 220,
              //   fit: BoxFit.cover,
              // ),

              // TODO: Duration overlay (bottom-right corner)
              // Positioned(
              //   bottom: 8,
              //   right: 8,
              //   child: Container(
              //     padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              //     color: Colors.black87,
              //     child: Text(
              //       video.duration,
              //       style: TextStyle(color: Colors.white, fontSize: 12),
              //     ),
              //   ),
              // ),

              // PLACEHOLDER for now
              Container(
                width: double.infinity,
                height: 220,
                color: Colors.grey[800],
                child: const Center(
                  child: Icon(Icons.play_circle_outline, size: 64, color: Colors.white54),
                ),
              ),
            ],
          ),

          // ============================================================
          // VIDEO INFO SECTION (below thumbnail)
          // ============================================================
          // TODO: Create Row with channel image and video details
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // TODO: Channel profile image (circular)
                // CircleAvatar(
                //   radius: 18,
                //   backgroundImage: NetworkImage(video.channelImage),
                // ),

                // PLACEHOLDER channel image
                CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.grey[700],
                  child: const Icon(Icons.person, color: Colors.white54),
                ),

                const SizedBox(width: 12),

                // TODO: Video title, channel name, views, and time
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // TODO: Video title (max 2 lines)
                      // Text(
                      //   video.title,
                      //   maxLines: 2,
                      //   overflow: TextOverflow.ellipsis,
                      //   style: TextStyle(
                      //     color: Colors.white,
                      //     fontSize: 14,
                      //     fontWeight: FontWeight.w500,
                      //   ),
                      // ),

                      // PLACEHOLDER title
                      const Text(
                        'Video Title Goes Here',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 4),

                      // TODO: Video metadata (channel • views • time ago)
                      // Text(
                      //   '${video.channelName} • ${_formatViews(video.views)} views • ${video.timeAgo}',
                      //   style: TextStyle(
                      //     color: Colors.grey[400],
                      //     fontSize: 12,
                      //   ),
                      // ),

                      // PLACEHOLDER metadata
                      Text(
                        'Channel Name • 1.2M views • 2 days ago',
                        style: TextStyle(
                          color: Colors.grey[400],
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),

                // TODO: More options menu (vertical dots)
                IconButton(
                  icon: const Icon(Icons.more_vert, color: Colors.white),
                  onPressed: () {
                    // TODO: Show bottom sheet with options:
                    // - Save to Watch Later
                    // - Save to Playlist
                    // - Share
                    // - Not Interested
                    // - Don't recommend channel
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TODO: Create helper method to format view count
  // String _formatViews(int views) {
  //   if (views >= 1000000) {
  //     return '${(views / 1000000).toStringAsFixed(1)}M';
  //   } else if (views >= 1000) {
  //     return '${(views / 1000).toStringAsFixed(1)}K';
  //   } else {
  //     return views.toString();
  //   }
  // }
}

// ============================================================================
// LEARNING OBJECTIVES:
// ============================================================================
// 1. Create reusable custom widgets
// 2. Use Stack for layered UI (thumbnail + duration overlay)
// 3. Format numbers for display (views count)
// 4. Handle text overflow with ellipsis
// 5. Navigate to another screen with data
//
// UI STRUCTURE:
// VideoCard
// ├── GestureDetector (for tap navigation)
//     ├── Column
//         ├── Stack (Thumbnail + Duration)
//         ├── Row (Channel info + Video details)
//             ├── CircleAvatar (Channel image)
//             ├── Column (Title + Metadata)
//             ├── IconButton (More options)
// ============================================================================

// ============================================================================
// VIDEO PLAYER SCREEN - Full screen video player with comments
// ============================================================================
// TODO: Import packages
// - material.dart
// - video_player package (add to pubspec.yaml first!)
// - Video and Comment models
// - CommentWidget

import 'package:flutter/material.dart';

class VideoPlayerScreen extends StatefulWidget {
  // TODO: Add required parameter: final Video video;
  const VideoPlayerScreen({super.key});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  // TODO: Add state variables
  // - VideoPlayerController? _controller;
  // - List<Comment> _comments = [];
  // - bool _isLoading = true;
  // - bool _showControls = true;

  @override
  void initState() {
    super.initState();
    // TODO: Initialize video player
    // _controller = VideoPlayerController.network(widget.video.videoUrl)
    //   ..initialize().then((_) {
    //     setState(() {}); // Refresh when video is ready
    //     _controller!.play(); // Auto-play
    //   });
    //
    // TODO: Fetch comments
    // _fetchComments();
  }

  @override
  void dispose() {
    // TODO: Dispose video controller
    // _controller?.dispose();
    super.dispose();
  }

  // TODO: Create _fetchComments() method
  // WHAT IT DOES: Fetch comments from Supabase with nested replies
  // QUERY STRUCTURE:
  // final response = await Supabase.instance.client
  //   .from('comments')
  //   .select('*, replies:comments(*)')  // Recursive join for replies
  //   .eq('video_id', widget.video.id)
  //   .is_('parent_comment_id', null)  // Only top-level comments
  //   .order('created_at', ascending: false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // ============================================================
            // VIDEO PLAYER SECTION
            // ============================================================
            // TODO: Video player with controls
            // AspectRatio(
            //   aspectRatio: 16 / 9,
            //   child: Stack(
            //     children: [
            //       // Video player
            //       _controller != null && _controller!.value.isInitialized
            //         ? VideoPlayer(_controller!)
            //         : Container(
            //             color: Colors.black,
            //             child: Center(child: CircularProgressIndicator()),
            //           ),
            //
            //       // Play/Pause overlay
            //       if (_showControls)
            //         Center(
            //           child: IconButton(
            //             icon: Icon(
            //               _controller!.value.isPlaying
            //                 ? Icons.pause
            //                 : Icons.play_arrow,
            //               size: 64,
            //               color: Colors.white,
            //             ),
            //             onPressed: () {
            //               setState(() {
            //                 _controller!.value.isPlaying
            //                   ? _controller!.pause()
            //                   : _controller!.play();
            //               });
            //             },
            //           ),
            //         ),
            //     ],
            //   ),
            // ),

            // PLACEHOLDER video player
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Container(
                color: Colors.grey[900],
                child: const Center(
                  child: Icon(Icons.play_circle_outline, size: 80, color: Colors.white54),
                ),
              ),
            ),

            // ============================================================
            // VIDEO DETAILS & COMMENTS
            // ============================================================
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // TODO: Video title and metadata
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // TODO: Video title
                          // Text(
                          //   widget.video.title,
                          //   style: TextStyle(
                          //     color: Colors.white,
                          //     fontSize: 18,
                          //     fontWeight: FontWeight.bold,
                          //   ),
                          // ),

                          // PLACEHOLDER title
                          const Text(
                            'Video Title Here',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          // TODO: Views and date
                          // Text(
                          //   '${widget.video.views} views • ${widget.video.timeAgo}',
                          //   style: TextStyle(color: Colors.grey),
                          // ),

                          // PLACEHOLDER views
                          const Text(
                            '1.2M views • 2 days ago',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),

                    // TODO: Action buttons row (Like, Dislike, Share, Save)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildActionButton(Icons.thumb_up_outlined, 'Like'),
                          _buildActionButton(Icons.thumb_down_outlined, 'Dislike'),
                          _buildActionButton(Icons.share, 'Share'),
                          _buildActionButton(Icons.download, 'Download'),
                          _buildActionButton(Icons.playlist_add, 'Save'),
                        ],
                      ),
                    ),

                    const Divider(color: Colors.grey),

                    // TODO: Channel info with subscribe button
                    // (Show channel avatar, name, subscriber count, Subscribe button)

                    const Divider(color: Colors.grey),

                    // TODO: Video description (collapsible)

                    const Divider(color: Colors.grey),

                    // ============================================================
                    // COMMENTS SECTION
                    // ============================================================
                    // TODO: Comments header
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        'Comments',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    // TODO: Comments list
                    // ListView.builder(
                    //   shrinkWrap: true,
                    //   physics: NeverScrollableScrollPhysics(),
                    //   itemCount: _comments.length,
                    //   itemBuilder: (context, index) {
                    //     return CommentWidget(comment: _comments[index]);
                    //   },
                    // ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return Column(
      children: [
        IconButton(
          icon: Icon(icon, color: Colors.white),
          onPressed: () {
            // TODO: Implement action
          },
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
      ],
    );
  }
}

// ============================================================================
// LEARNING OBJECTIVES:
// ============================================================================
// 1. Use video_player package for video playback
// 2. Create custom video controls (play/pause/seek)
// 3. Build collapsible sections (description)
// 4. Implement nested comments with recursive widgets
// 5. Handle async video initialization
//
// PACKAGES NEEDED (add to pubspec.yaml):
// dependencies:
//   video_player: ^2.8.0
//   chewie: ^1.7.0  # (optional) provides ready-made controls
//
// NEXT STEPS:
// 1. Create CommentWidget for displaying comments with replies
// 2. Add video progress bar with seeking
// 3. Implement like/dislike functionality
// 4. Add comment posting UI
// ============================================================================

// ============================================================================
// VIDEO MODEL
// ============================================================================
// TODO: Create a Video class to represent YouTube video data
// WHAT IT DOES: Blueprint for video objects with all necessary information

class Video {
  // TODO: Add these properties:
  // - id: String? (nullable, from database)
  // - title: String (video title)
  // - description: String (video description)
  // - thumbnailUrl: String (URL to thumbnail image)
  // - videoUrl: String (URL to actual video file)
  // - channelId: String (which channel uploaded this)
  // - channelName: String (channel display name)
  // - channelImage: String (channel profile picture URL)
  // - views: int (view count)
  // - likes: int (like count)
  // - createdAt: DateTime (when video was uploaded)
  // - duration: String (e.g., "10:23")
  // - timeAgo: String (e.g., "2 days ago")

  // TODO: Create constructor with all required fields
  // HINT: id can be nullable (not required when creating new video)
  // HINT: Use 'required' keyword for mandatory fields

  // TODO: Create factory constructor fromJson()
  // WHAT IT DOES: Converts Supabase JSON response to Video object
  // STEPS:
  // 1. Parse created_at string to DateTime using DateTime.parse()
  // 2. Calculate time ago (same logic as Instagram clone)
  //    - If > 30 days: "X months ago"
  //    - If > 1 day: "X days ago"
  //    - If > 1 hour: "X hours ago"
  //    - Else: "X minutes ago"
  // 3. Return Video object with all fields mapped from JSON
  //
  // JSON STRUCTURE FROM SUPABASE:
  // {
  //   'id': 'uuid-string',
  //   'title': 'How to Build Flutter Apps',
  //   'description': 'Learn Flutter from scratch...',
  //   'thumbnail_url': 'https://...',
  //   'video_url': 'https://...',
  //   'channel_id': 'uuid-string',
  //   'channel_name': 'Tech Channel', // from joined table
  //   'channel_image': 'https://...',  // from joined table
  //   'views': 1000,
  //   'likes': 50,
  //   'duration': '10:23',
  //   'created_at': '2024-01-15T10:30:00.000Z'
  // }

  // TODO: Create toJson() method
  // WHAT IT DOES: Converts Video object to JSON for saving to Supabase
  // RETURN: Map<String, dynamic> with database column names
}

// ============================================================================
// EXAMPLE USAGE:
// ============================================================================
// // Creating a video from database response:
// final video = Video.fromJson(jsonData);
//
// // Saving a new video to database:
// final videoData = video.toJson();
// await supabase.from('videos').insert(videoData);
// ============================================================================

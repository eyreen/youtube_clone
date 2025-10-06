// ============================================================================
// SUPABASE CONFIGURATION
// ============================================================================
// TODO: Store your Supabase project credentials here
// WHAT IT DOES: Centralizes all Supabase settings in one place

class SupabaseConfig {
  // TODO: Replace with your actual Supabase URL
  // HOW TO GET IT:
  // 1. Go to https://supabase.com
  // 2. Create a new project
  // 3. Go to Project Settings -> API
  // 4. Copy the "Project URL"
  // FORMAT: https://YOUR-PROJECT-ID.supabase.co
  static const String supabaseUrl = 'YOUR_SUPABASE_URL_HERE';

  // TODO: Replace with your actual Supabase anon key
  // HOW TO GET IT:
  // 1. Same page as above (Project Settings -> API)
  // 2. Copy the "anon/public" key
  // NOTE: This key is safe to expose in client-side code
  static const String supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY_HERE';

  // TODO: Create these storage buckets in Supabase Dashboard -> Storage
  // BUCKET FOR VIDEO THUMBNAILS: Store video preview images
  static const String thumbnailsBucket = 'video_thumbnails';

  // BUCKET FOR ACTUAL VIDEOS: Store video files (MP4, etc.)
  static const String videosBucket = 'videos';

  // BUCKET FOR CHANNEL PROFILE IMAGES: Store channel avatars
  static const String channelImagesBucket = 'channel_images';
}

// ============================================================================
// REQUIRED SUPABASE TABLES (Create these in Supabase Dashboard -> Database)
// ============================================================================
//
// TABLE: videos
// Columns:
// - id: uuid (primary key, auto-generated)
// - title: text (video title)
// - description: text (video description)
// - thumbnail_url: text (URL to thumbnail image)
// - video_url: text (URL to video file)
// - channel_id: uuid (foreign key to channels.id)
// - views: int8 (number of views, default 0)
// - likes: int8 (number of likes, default 0)
// - created_at: timestamp (auto-generated)
//
// TABLE: channels
// Columns:
// - id: uuid (primary key, auto-generated)
// - name: text (channel name)
// - profile_image: text (URL to profile image)
// - subscribers: int8 (subscriber count, default 0)
// - description: text (channel description)
// - created_at: timestamp (auto-generated)
//
// TABLE: comments
// Columns:
// - id: uuid (primary key, auto-generated)
// - video_id: uuid (foreign key to videos.id)
// - user_id: uuid (user who commented)
// - text: text (comment content)
// - parent_comment_id: uuid (nullable, for replies)
// - likes: int8 (number of likes, default 0)
// - created_at: timestamp (auto-generated)
//
// TABLE: subscriptions
// Columns:
// - id: uuid (primary key, auto-generated)
// - user_id: uuid (user who subscribed)
// - channel_id: uuid (foreign key to channels.id)
// - created_at: timestamp (auto-generated)
//
// ============================================================================

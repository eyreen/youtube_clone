// ============================================================================
// COMMENT MODEL
// ============================================================================
// TODO: Create a Comment class for YouTube-style comments with nested replies

class Comment {
  // TODO: Add these properties:
  // - id: String?
  // - videoId: String (which video this comment belongs to)
  // - userId: String (who wrote this comment)
  // - username: String (display name of commenter)
  // - userImage: String (commenter's profile picture)
  // - text: String (comment content)
  // - likes: int (number of likes)
  // - createdAt: DateTime
  // - timeAgo: String (e.g., "2 hours ago")
  // - parentCommentId: String? (nullable - if this is a reply to another comment)
  // - replies: List<Comment> (for nested replies - start with empty list)

  // TODO: Create constructor
  // HINT: replies should default to empty list []

  // TODO: Create factory fromJson()
  // WHAT IT DOES: Converts Supabase JSON to Comment object
  // SPECIAL CASE: Handle nested replies recursively
  // If JSON contains 'replies' array, map each to Comment.fromJson()
  //
  // JSON STRUCTURE:
  // {
  //   'id': 'uuid',
  //   'video_id': 'uuid',
  //   'user_id': 'uuid',
  //   'username': 'John Doe',
  //   'user_image': 'https://...',
  //   'text': 'Great video!',
  //   'likes': 5,
  //   'created_at': '2024-01-15T10:30:00.000Z',
  //   'parent_comment_id': null,  // or 'uuid' if it's a reply
  //   'replies': [...]  // array of nested comments
  // }

  // TODO: Create toJson() method
  // NOTE: Don't include 'replies' in toJson (they're saved separately)

  // TODO: Helper method: bool isReply()
  // WHAT IT DOES: Returns true if parentCommentId is not null
  // USE CASE: To determine if this is a top-level comment or a reply
}

// ============================================================================
// KEY CONCEPT: Nested Comments (Recursive Structure)
// ============================================================================
// YouTube allows replies to comments, creating a tree structure:
//
// Comment 1 (parent)
//   ├── Reply 1.1 (child of Comment 1)
//   ├── Reply 1.2 (child of Comment 1)
//   │   └── Reply 1.2.1 (child of Reply 1.2)
//   └── Reply 1.3 (child of Comment 1)
//
// Comment 2 (parent)
//   └── Reply 2.1 (child of Comment 2)
//
// To display this, you'll use a recursive widget that shows:
// 1. The comment
// 2. Its replies (which are also comments, so same widget!)
// ============================================================================

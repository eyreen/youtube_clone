// ============================================================================
// CHANNEL MODEL
// ============================================================================
// TODO: Create a Channel class to represent YouTube channels

class Channel {
  // TODO: Add these properties:
  // - id: String?
  // - name: String (channel name)
  // - profileImage: String (channel avatar URL)
  // - subscribers: int (subscriber count)
  // - description: String (channel bio/about)
  // - createdAt: DateTime
  // - isSubscribed: bool (has current user subscribed? - not final, can change)

  // TODO: Create constructor
  // HINT: isSubscribed should default to false

  // TODO: Create factory fromJson()
  // WHAT IT DOES: Converts Supabase JSON to Channel object
  //
  // JSON STRUCTURE:
  // {
  //   'id': 'uuid',
  //   'name': 'Tech Tutorials',
  //   'profile_image': 'https://...',
  //   'subscribers': 10000,
  //   'description': 'Learn programming with us!',
  //   'created_at': '2024-01-01T00:00:00.000Z'
  // }

  // TODO: Create toJson() method

  // TODO: Helper method: String getSubscriberCount()
  // WHAT IT DOES: Formats subscriber count (e.g., 1000 -> "1K", 1000000 -> "1M")
  // LOGIC:
  // - If >= 1,000,000: return "${(subscribers / 1000000).toStringAsFixed(1)}M"
  // - If >= 1,000: return "${(subscribers / 1000).toStringAsFixed(1)}K"
  // - Else: return subscribers.toString()
  //
  // EXAMPLES:
  // - 500 -> "500"
  // - 1,500 -> "1.5K"
  // - 1,200,000 -> "1.2M"
}

// ============================================================================
// USAGE EXAMPLE:
// ============================================================================
// final channel = Channel.fromJson(jsonData);
// print(channel.getSubscriberCount()); // "1.5K subscribers"
// ============================================================================

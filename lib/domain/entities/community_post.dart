class CommunityPost {
  final String id;
  final String ownerId;
  final String petName;
  final String petEmoji;
  final String mediaType; // 'photo' | 'video'
  final String mediaUrl;
  final String description;
  Map<String, int> reactions; // e.g., {'like': 0, 'funny': 0}
  List<Comment> comments;

  CommunityPost({
    required this.id,
    required this.ownerId,
    required this.petName,
    required this.petEmoji,
    required this.mediaType,
    required this.mediaUrl,
    required this.description,
    this.reactions = const {'like': 0, 'funny': 0},
    this.comments = const [],
  });
}

class Comment {
  final String id;
  final String author;
  final String text;
  final List<Comment> replies;

  Comment({
    required this.id,
    required this.author,
    required this.text,
    this.replies = const [],
  });
}

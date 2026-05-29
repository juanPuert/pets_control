import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../domain/entities/community_post.dart';

final communityPostsProvider = StateNotifierProvider<CommunityPostsNotifier, List<CommunityPost>>((ref) {
  return CommunityPostsNotifier();
});

const currentUserId = "user_123";

final myPostsProvider = Provider<List<CommunityPost>>((ref) {
  final allPosts = ref.watch(communityPostsProvider);
  return allPosts.where((post) => post.ownerId == currentUserId).toList();
});

final otherPostsProvider = Provider<List<CommunityPost>>((ref) {
  final allPosts = ref.watch(communityPostsProvider);
  return allPosts.where((post) => post.ownerId != currentUserId).toList();
});

class CommunityPostsNotifier extends StateNotifier<List<CommunityPost>> {
  CommunityPostsNotifier() : super([]);

  void addPost(CommunityPost post) {
    state = [post, ...state];
  }

  void toggleReaction(String postId, String reactionType) {
    state = [
      for (final post in state)
        if (post.id == postId)
          CommunityPost(
            id: post.id,
            ownerId: post.ownerId,
            petName: post.petName,
            petEmoji: post.petEmoji,
            mediaType: post.mediaType,
            mediaUrl: post.mediaUrl,
            description: post.description,
            reactions: {
              ...post.reactions,
              reactionType: (post.reactions[reactionType] ?? 0) + 1,
            },
            comments: post.comments,
          )
        else
          post
    ];
  }

  void addComment(String postId, Comment comment, {String? parentCommentId}) {
    state = [
      for (final post in state)
        if (post.id == postId)
          CommunityPost(
            id: post.id,
            ownerId: post.ownerId,
            petName: post.petName,
            petEmoji: post.petEmoji,
            mediaType: post.mediaType,
            mediaUrl: post.mediaUrl,
            description: post.description,
            reactions: post.reactions,
            comments: _addCommentRecursive(post.comments, comment, parentCommentId),
          )
        else
          post
    ];
  }

  List<Comment> _addCommentRecursive(List<Comment> comments, Comment newComment, String? parentId) {
    if (parentId == null) {
      return [...comments, newComment];
    }
    return [
      for (final comment in comments)
        if (comment.id == parentId)
          Comment(
            id: comment.id,
            author: comment.author,
            text: comment.text,
            replies: [...comment.replies, newComment],
          )
        else
          Comment(
            id: comment.id,
            author: comment.author,
            text: comment.text,
            replies: _addCommentRecursive(comment.replies, newComment, parentId),
          )
    ];
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pets_control/domain/entities/community_post.dart';
import '../../application/providers/community_provider.dart';
import '../widgets/forms/add_post_form.dart';

class CommunityScreen extends ConsumerWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final myPosts = ref.watch(myPostsProvider);
    final otherPosts = ref.watch(otherPostsProvider);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Comunidad"),
          bottom: const TabBar(
            tabs: [
              Tab(text: "Mi Mascota"),
              Tab(text: "Otros"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildPostList(myPosts, ref),
            _buildPostList(otherPosts, ref),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => showDialog(context: context, builder: (_) => const AddPostForm()),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  Widget _buildPostList(List<CommunityPost> posts, WidgetRef ref) {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return Card(
          margin: const EdgeInsets.all(8),
          child: Column(
            children: [
              ListTile(
                leading: Text(post.petEmoji),
                title: Text(post.petName),
              ),
              Container(height: 200, color: Colors.grey.shade200, child: Center(child: Text(post.mediaType))),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(post.description),
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.favorite_border),
                    onPressed: () => ref.read(communityPostsProvider.notifier).toggleReaction(post.id, 'like'),
                  ),
                  Text("${post.reactions['like'] ?? 0}"),
                  IconButton(
                    icon: const Icon(Icons.emoji_emotions_outlined),
                    onPressed: () => ref.read(communityPostsProvider.notifier).toggleReaction(post.id, 'funny'),
                  ),
                  Text("${post.reactions['funny'] ?? 0}"),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.comment),
                    onPressed: () => _showCommentsModal(context, ref, post),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  void _showCommentsModal(BuildContext context, WidgetRef ref, CommunityPost post) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: post.comments.map((c) => ListTile(title: Text(c.author), subtitle: Text(c.text))).toList(),
              ),
            ),
            TextField(
              decoration: const InputDecoration(hintText: "Escribe un comentario..."),
              onSubmitted: (text) {
                ref.read(communityPostsProvider.notifier).addComment(
                  post.id,
                  Comment(id: DateTime.now().toString(), author: "Yo", text: text),
                );
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../models/research_post.dart';
import '../models/comment.dart';
import 'feed_repository.dart';

class CommentsPage extends StatefulWidget {
  final ResearchPost post;

  const CommentsPage({super.key, required this.post});

  @override
  State<CommentsPage> createState() => _CommentsPageState();
}

class _CommentsPageState extends State<CommentsPage> {
  final _controller = TextEditingController();

  Future<void> _addComment() async {
    if (_controller.text.isEmpty) return;

    await FeedRepository.addCommentToResearch(
      widget.post,
      Comment(
        author: 'Cidadão',
        content: _controller.text,
        createdAt: DateTime.now(),
      ),
    );

    _controller.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Comentários')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: widget.post.comments.length,
              itemBuilder: (context, index) {
                final comment = widget.post.comments[index];
                return ListTile(
                  title: Text(comment.author),
                  subtitle: Text(comment.content),
                  trailing: Text(
                    '${comment.createdAt.hour}:${comment.createdAt.minute}',
                    style: const TextStyle(fontSize: 12),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Escreva um comentário...',
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: _addComment,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

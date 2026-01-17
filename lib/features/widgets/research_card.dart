import 'package:flutter/material.dart';
import '../../models/research_post.dart';
import '../comments_page.dart';

class ResearchCard extends StatelessWidget {
  final ResearchPost post;

  const ResearchCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              post.title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(post.summary),

            const SizedBox(height: 8),

            Text(
              'Autor: ${post.author}',
              style: const TextStyle(fontSize: 12),
            ),

            const SizedBox(height: 8),

            /// 🔥 BOTÃO DE COMENTÁRIOS (SEM BLOQUEIO)
            TextButton.icon(
              icon: const Icon(Icons.comment),
              label: Text('${post.comments.length} comentários'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CommentsPage(post: post),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}


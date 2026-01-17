import 'comment.dart';

class ResearchPost {
  final String title;
  final String summary;
  final String author;
  final DateTime createdAt;
  final String? imagePath;
  final List<Comment> comments;

  ResearchPost({
    required this.title,
    required this.summary,
    required this.author,
    required this.createdAt,
    this.imagePath,
    List<Comment>? comments,
  }) : comments = comments ?? [];

  Map<String, dynamic> toJson() => {
        'title': title,
        'summary': summary,
        'author': author,
        'createdAt': createdAt.toIso8601String(),
        'imagePath': imagePath,
        'comments': comments.map((c) => c.toJson()).toList(),
      };

  factory ResearchPost.fromJson(Map<String, dynamic> json) {
    return ResearchPost(
      title: json['title'],
      summary: json['summary'],
      author: json['author'],
      createdAt: DateTime.parse(json['createdAt']),
      imagePath: json['imagePath'],
      comments: (json['comments'] as List<dynamic>)
          .map((c) => Comment.fromJson(c))
          .toList(),
    );
  }
}



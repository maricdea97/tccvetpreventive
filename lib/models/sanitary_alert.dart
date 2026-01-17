import 'comment.dart';

class SanitaryAlert {
  final String title;
  final String description;
  final String region;
  final String issuer;
  final DateTime createdAt;
  final String? imagePath;
  final List<Comment> comments;

  SanitaryAlert({
    required this.title,
    required this.description,
    required this.region,
    required this.issuer,
    required this.createdAt,
    this.imagePath,
    List<Comment>? comments,
  }) : comments = comments ?? [];

  Map<String, dynamic> toJson() => {
        'title': title,
        'description': description,
        'region': region,
        'issuer': issuer,
        'createdAt': createdAt.toIso8601String(),
        'imagePath': imagePath,
        'comments': comments.map((c) => c.toJson()).toList(),
      };

  factory SanitaryAlert.fromJson(Map<String, dynamic> json) {
    return SanitaryAlert(
      title: json['title'],
      description: json['description'],
      region: json['region'],
      issuer: json['issuer'],
      createdAt: DateTime.parse(json['createdAt']),
      imagePath: json['imagePath'],
      comments: (json['comments'] as List<dynamic>? ?? [])
          .map((c) => Comment.fromJson(c))
          .toList(),
    );
  }
}

/// MODEL : représente un post de l'API JSONPlaceholder.
class Post {
  final int? id;
  final int userId;
  final String title;
  final String body;

  const Post({
    this.id,
    this.userId = 1,
    required this.title,
    required this.body,
  });

  /// JSON -> objet Post
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'] as int?,
      userId: json['userId'] as int? ?? 1,
      title: json['title'] as String? ?? '',
      body: json['body'] as String? ?? '',
    );
  }

  /// Objet Post -> JSON (pour le POST)
  Map<String, dynamic> toJson() => {
        'userId': userId,
        'title': title,
        'body': body,
      };
}

class Post {

  const Post({
    required this.id,
    required this.username,
    required this.avatar,
    required this.content,
    required this.image,
    required this.createdAt,
  });
  final String id;
  final String username;
  final String avatar;
  final String content;
  final String? image;
  final DateTime createdAt;
}
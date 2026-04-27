import '../../domain/entities/post.dart';

class PostDto {
  factory PostDto.fromJson(Map<String, Object?> json) {
    return PostDto(
      id: json['id'] as String,
      username: json['username'] as String,
      avatar: json['avatar'] as String,
      content: json['content'] as String,
      image: json['image'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  const PostDto({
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

  Post toDomain() {
    return Post(
      id: id,
      username: username,
      avatar: avatar,
      content: content,
      image: image,
      createdAt: createdAt,
    );
  }
}

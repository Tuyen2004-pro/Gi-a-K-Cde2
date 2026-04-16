class Post {
  final String title;
  final String description;
  final String image;
  final String date;

  Post({
    required this.title,
    required this.description,
    required this.image,
    required this.date,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      title: json['title'] ?? 'No title',
      description: json['description'] ?? 'No description',
      image: json['urlToImage'] ?? '',
      date: json['publishedAt'] ?? '',
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is Post && runtimeType == other.runtimeType && title == other.title;

  @override
  int get hashCode => title.hashCode;
}
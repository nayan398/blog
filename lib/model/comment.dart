class Author {
  final String name;
  final String avatarUrl;

  const Author({required this.name, required this.avatarUrl});
}

class Comment {
  final Author author;
  final String text;
  final String timeAgo;

  const Comment({required this.author, required this.text, required this.timeAgo});
}

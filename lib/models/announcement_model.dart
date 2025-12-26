class Announcement {
  final String id;
  final String title;
  final String content;
  final String preview;
  final String author;
  final DateTime createdAt;
  final String category;
  final List<String> attachments;

  Announcement({
    required this.id,
    required this.title,
    required this.content,
    required this.preview,
    required this.author,
    required this.createdAt,
    required this.category,
    required this.attachments,
  });
}

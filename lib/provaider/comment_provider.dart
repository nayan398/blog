import 'package:flutter/material.dart';
import '../model/comment.dart';


class CommentProvider with ChangeNotifier {
  final List<Comment> _comments = [
    const Comment(
      author: Author(name: 'Liam Walker', avatarUrl: 'assets/liam_avatar.png'),
      text: "Great article! I'm particularly interested in the section on renewable energy. Do you have any recommendations for further reading on the topic?",
      timeAgo: '2d',
    ),
    const Comment(
      author: Author(name: 'Olivia Harper', avatarUrl: 'assets/olivia_avatar.png'),
      text: "Thanks for your feedback, Liam! I'd recommend checking out the latest reports from the International Renewable Energy Agency (IRENA) for comprehensive data and insights.",
      timeAgo: '1d',
    ),
  ];

  List<Comment> get comments => _comments;

  void addComment(Comment comment) {
    _comments.add(comment);
    notifyListeners(); // UI auto update হবে
  }
}

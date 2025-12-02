import 'package:flutter/material.dart';
import '../model/blog.dart';

class BookmarkProvider extends ChangeNotifier {
  final List<Blog> _bookmarks = [];

  List<Blog> get bookmarks => _bookmarks;

  void addBookmark(Blog blog) {
    if (!_bookmarks.contains(blog)) {
      _bookmarks.add(blog);
      notifyListeners();
    }
  }

  void removeBookmark(Blog blog) {
    _bookmarks.remove(blog);
    notifyListeners();
  }

  bool isBookmarked(Blog blog) {
    return _bookmarks.contains(blog);
  }
}

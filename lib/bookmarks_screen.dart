import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provaider/bookmark_provider.dart';
import '../model/blog.dart';
import 'blog_details.dart';

class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({super.key});

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Blog> _filteredBookmarks = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final bookmarkProvider = Provider.of<BookmarkProvider>(
        context,
        listen: false,
      );
      _filteredBookmarks = bookmarkProvider.bookmarks;
      _searchController.addListener(_filterBookmarks);
    });
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterBookmarks);
    _searchController.dispose();
    super.dispose();
  }

  void _filterBookmarks() {
    final query = _searchController.text.toLowerCase();
    final allBookmarks = Provider.of<BookmarkProvider>(
      context,
      listen: false,
    ).bookmarks;

    setState(() {
      _filteredBookmarks = allBookmarks.where((blog) {
        return blog.title.toLowerCase().contains(query) ||
            blog.description.toLowerCase().contains(query) ||
            blog.category.toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bookmarkProvider = Provider.of<BookmarkProvider>(context);
    final bookmarks = bookmarkProvider.bookmarks;

    if (_searchController.text.isEmpty &&
        _filteredBookmarks.length != bookmarks.length) {
      _filteredBookmarks = bookmarks;
    }

    return Scaffold(
      backgroundColor: const Color(0xFF0E0E11),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0E0E11),
        elevation: 0,
        // ব্যাক বাটন এবং তার ফাঁকা জায়গা সরিয়ে দেওয়ার জন্য
        automaticallyImplyLeading: false,

        // leading প্রপার্টিটি বাদ দেওয়া হলো
        title: const Text(
          'Bookmarks',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1F1F25),
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: _searchController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  hintText: 'Search bookmarks',
                  hintStyle: TextStyle(color: Colors.white54),
                  prefixIcon: Icon(Icons.search, color: Colors.white54),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 15,
                    horizontal: 10,
                  ),
                ),
              ),
            ),
          ),

          Expanded(
            child: _filteredBookmarks.isEmpty
                ? Center(
                    child: Text(
                      _searchController.text.isEmpty
                          ? 'No Bookmarks Yet'
                          : 'No results found for "${_searchController.text}"',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 18,
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    itemCount: _filteredBookmarks.length,
                    separatorBuilder: (context, index) => const Divider(
                      color: Colors.white10,
                      height: 25,
                      indent: 10,
                      endIndent: 10,
                    ),
                    itemBuilder: (context, index) {
                      final blog = _filteredBookmarks[index];
                      return _buildBookmarkItem(context, blog);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookmarkItem(BuildContext context, Blog blog) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => BlogDetails(blog: blog)),
        );
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              blog.image,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 80,
                height: 80,
                color: Colors.grey.shade800,
                child: const Icon(
                  Icons.image_not_supported,
                  color: Colors.white54,
                  size: 30,
                ),
              ),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  blog.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 5),
                Text(
                  blog.description,
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

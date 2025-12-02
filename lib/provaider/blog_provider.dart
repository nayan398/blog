import 'package:flutter/material.dart';
import '../model/blog.dart';

class BlogProvider with ChangeNotifier {
  // Sample data
  final List<Blog> _blogs = [
    Blog(
      category: 'Technology',
      title: 'The Future of AI in Software Development',
      description: 'Explore how AI is transforming software development, from code generation to automated testing.',
      image: 'assets/image/b2.png',
    ),
    Blog(
      category: 'Design',
      title: 'Mastering User Interface Design Principles',
      description: 'Learn essential UI design principles to create intuitive and engaging user interfaces.',
      image: 'assets/image/b3.png',
    ),
    Blog(
      category: 'Productivity',
      title: 'Time Management Techniques for Professionals',
      description: 'Discover effective time management strategies to boost your productivity and achieve your goals.',
      image: 'assets/image/b4.png',
    ),
    Blog(
      category: 'Career',
      title: 'Building a Strong Professional Network',
      description: 'Tips for expanding your professional network and leveraging connections for career growth.',
      image: 'assets/image/b5.png',
    ),
  ];

  List<Blog> get blogs => _blogs;

  // Optional: Add more blogs dynamically
  void addBlog(Blog blog) {
    _blogs.add(blog);
    notifyListeners(); // UI refresh হবে
  }
}

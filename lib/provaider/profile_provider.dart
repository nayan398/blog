import 'package:flutter/material.dart';
import '../model/user.dart';


class ProfileProvider with ChangeNotifier {
  // প্রাথমিক ডেটা
  User _currentUser = User(
    displayName: 'Nayan Adhikari',
    handle: '@nayanadhikari',
    email: 'nayanadhikari398@gmail.com',
    bio: 'Software Engineer',
    imageUrl: 'assets/image/b2.png',
  );

  User get currentUser => _currentUser;

  // প্রোফাইল আপডেট করার ফাংশন
  void updateProfile({
    required String newDisplayName,
    required String newEmail,
    required String newBio,
  }) {
    // শুধুমাত্র ইনপুট ফিল্ডের ডেটা আপডেট করা হচ্ছে
    _currentUser.displayName = newDisplayName;
    _currentUser.email = newEmail;
    _currentUser.bio = newBio;

    // UI আপডেট করার জন্য notifyListeners() কল করা হলো
    notifyListeners();

    debugPrint('Profile Updated: Display Name: $newDisplayName');
  }
}
import 'package:blog/provaider/profile_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  // কন্ট্রোলার ডেটা ইনপুট নেওয়ার জন্য
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _bioController;

  @override
  void initState() {
    super.initState();
    // প্রোভাইডার থেকে প্রাথমিক ডেটা নিন এবং কন্ট্রোলারে সেট করুন
    // listen: false ব্যবহার করা হয়েছে কারণ আমরা এখানে শুধু ডেটা অ্যাক্সেস করছি
    final user = Provider.of<ProfileProvider>(
      context,
      listen: false,
    ).currentUser;
    _nameController = TextEditingController(text: user.displayName);
    _emailController = TextEditingController(text: user.email);
    _bioController = TextEditingController(text: user.bio);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  // ইনপুট ফিল্ড ডিজাইনের রুটিন
  Widget _buildTextField({
    required String label,
    required TextEditingController controller, // কন্ট্রোলার গ্রহণ করা হলো
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // লেবেল
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),

        // ইনপুট ফিল্ড কন্টেইনার
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1F1F25), // ইনপুট বক্সের ডার্ক ব্যাকগ্রাউন্ড
            borderRadius: BorderRadius.circular(10),
          ),
          child: TextField(
            controller: controller, // কন্ট্রোলার যুক্ত করা হলো
            maxLines: maxLines,
            style: const TextStyle(color: Colors.white, fontSize: 16),
            decoration: InputDecoration(
              hintText: 'Enter $label',
              hintStyle: const TextStyle(color: Colors.white54),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 15,
                vertical: maxLines > 1
                    ? 12
                    : 15, // Bio-এর জন্য প্যাডিং অ্যাডজাস্ট
              ),
            ),
          ),
        ),
        const SizedBox(height: 25),
      ],
    );
  }

  // সেভ করার ফাংশন
  void _saveChanges() {
    final profileProvider = Provider.of<ProfileProvider>(
      context,
      listen: false,
    );

    // প্রোভাইডারের আপডেট ফাংশন কল করা হলো
    profileProvider.updateProfile(
      newDisplayName: _nameController.text,
      newEmail: _emailController.text,
      newBio: _bioController.text,
    );

    // সেভ হওয়ার পর আগের পেজে ফিরে যান
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    // শুধুমাত্র হ্যান্ডেল এবং ইমেজ দেখানোর জন্য, পরিবর্তন শোনার দরকার নেই
    final user = Provider.of<ProfileProvider>(
      context,
      listen: false,
    ).currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFF0E0E11),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0E0E11),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Edit Profile',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              // --- প্রোফাইল ছবি ---
              ClipOval(
                child: Image.asset(
                  user.imageUrl,
                  width: 120,
                  height: 120,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 120,
                    height: 120,
                    color: Colors.grey.shade800,
                    child: const Icon(
                      Icons.person,
                      color: Colors.white54,
                      size: 60,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // --- নাম (হার্ডকোডেড নয়, ইনিশিয়াল ডেটা হিসেবে ব্যবহৃত) ---
              Text(
                user.displayName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),

              // --- হ্যান্ডেল ---
              Text(
                user.handle,
                style: const TextStyle(color: Colors.white70, fontSize: 16),
              ),
              const SizedBox(height: 40),

              // --- ইনপুট ফিল্ডগুলির ব্যবহার ---
              _buildTextField(
                label: 'Display Name',
                controller: _nameController,
              ),

              _buildTextField(label: 'Email', controller: _emailController),

              _buildTextField(
                label: 'Bio',
                controller: _bioController,
                maxLines: 5,
              ),

              const SizedBox(height: 10),

              // --- Save Changes বাটন ---
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _saveChanges, // ডেটা সেভ করার ফাংশন
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF05934),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Save Changes',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

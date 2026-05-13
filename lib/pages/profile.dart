import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // Data profil sesuai identitas kamu[cite: 1]
  String name = 'Winda Ningsih';
  String bio =
      'Multimedia professional & Web Developer. Fokus pada pengembangan Flutter dan Laravel.';
  String location = 'Jakarta, Indonesia';
  String email = 'winda.ningsih@example.com';
  String phone = '+62 812-3456-7890';
  String birthday = '15 November 2005';
  String occupation = 'Fullstack Developer & Student';

  String? avatarUrl;
  File? avatarFile;

  List<String> skills = ['Flutter', 'Laravel', 'UI/UX Design', 'Figma', 'PHP'];
  Map<String, Color> skillColors = {
    'Flutter': Colors.blue,
    'Laravel': Colors.deepOrangeAccent,
    'UI/UX Design': Colors.purple,
    'Figma': Colors.pink,
    'PHP': Colors.indigo,
  };

  void _updateProfile(Map<String, dynamic> updatedData) {
    setState(() {
      name = updatedData['name'] ?? name;
      bio = updatedData['bio'] ?? bio;
      location = updatedData['location'] ?? location;
      email = updatedData['email'] ?? email;
      phone = updatedData['phone'] ?? phone;
      birthday = updatedData['birthday'] ?? birthday;
      occupation = updatedData['occupation'] ?? occupation;
      avatarUrl = updatedData['avatarUrl'];
      avatarFile = updatedData['avatarFile'];
      skills = updatedData['skills'] ?? skills;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: const Color(0xFF667EEA),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                  ),
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Opacity(
                      opacity: 0.3,
                      child: Image.network(
                        'https://images.unsplash.com/photo-1519681393784-d120267933ba?q=80&w=870&auto=format&fit=crop',
                        fit: BoxFit.cover,
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 40),
                        GestureDetector(
                          onTap: () => _openEditProfileSheet(),
                          child: Container(
                            width: 110,
                            height: 110,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 4),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 15,
                                ),
                              ],
                              image: DecorationImage(
                                image: _getAvatarImage(),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          name,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          occupation,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'About Me',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    bio,
                    style: TextStyle(color: Colors.grey[700], height: 1.5),
                  ),

                  const SizedBox(height: 30),
                  const Text(
                    'Contact Information',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 15),
                  _buildInfoRow(Icons.email_outlined, email),
                  _buildInfoRow(Icons.phone_android_outlined, phone),
                  _buildInfoRow(Icons.location_on_outlined, location),

                  const SizedBox(height: 30),
                  const Text(
                    'Skills',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children:
                        skills
                            .map(
                              (skill) => _buildSkillChip(
                                skill,
                                skillColors[skill] ?? Colors.grey,
                              ),
                            )
                            .toList(),
                  ),

                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _openEditProfileSheet,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF667EEA),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Edit Profile',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  ImageProvider _getAvatarImage() {
    if (avatarFile != null) return FileImage(avatarFile!);
    if (avatarUrl != null && avatarUrl!.isNotEmpty)
      return NetworkImage(avatarUrl!);
    return const NetworkImage(
      'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
    );
  }

  void _openEditProfileSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => EditProfileSheet(
            currentData: {
              'name': name,
              'bio': bio,
              'location': location,
              'email': email,
              'phone': phone,
              'birthday': birthday,
              'occupation': occupation,
              'avatarUrl': avatarUrl,
              'avatarFile': avatarFile,
              'skills': skills,
            },
            onSave: _updateProfile,
          ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF667EEA), size: 22),
          const SizedBox(width: 15),
          Text(text, style: const TextStyle(fontSize: 15)),
        ],
      ),
    );
  }

  Widget _buildSkillChip(String label, Color color) {
    return Chip(
      label: Text(
        label,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
      backgroundColor: color,
      padding: const EdgeInsets.symmetric(horizontal: 5),
    );
  }
}

// --- CLASS YANG TADI HILANG ---
class EditProfileSheet extends StatefulWidget {
  final Map<String, dynamic> currentData;
  final Function(Map<String, dynamic>) onSave;

  const EditProfileSheet({
    super.key,
    required this.currentData,
    required this.onSave,
  });

  @override
  State<EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<EditProfileSheet> {
  late TextEditingController _nameController;
  late TextEditingController _bioController;
  late TextEditingController _occupationController;
  File? _selectedImage;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.currentData['name']);
    _bioController = TextEditingController(text: widget.currentData['bio']);
    _occupationController = TextEditingController(
      text: widget.currentData['occupation'],
    );
    _selectedImage = widget.currentData['avatarFile'];
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        top: 20,
        left: 20,
        right: 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Edit Profile',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: _pickImage,
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.grey[200],
                backgroundImage:
                    _selectedImage != null ? FileImage(_selectedImage!) : null,
                child:
                    _selectedImage == null
                        ? const Icon(Icons.camera_alt, size: 30)
                        : null,
              ),
            ),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Nama'),
            ),
            TextField(
              controller: _occupationController,
              decoration: const InputDecoration(labelText: 'Pekerjaan'),
            ),
            TextField(
              controller: _bioController,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Bio'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                widget.onSave({
                  'name': _nameController.text,
                  'occupation': _occupationController.text,
                  'bio': _bioController.text,
                  'avatarFile': _selectedImage,
                });
                Navigator.pop(context);
              },
              child: const Text('Simpan Perubahan'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

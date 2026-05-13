import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final String? nama;
  final String? skills;
  final String? experience;
  final String? education;

  const ProfilePage({
    super.key, 
    this.nama, 
    this.skills, 
    this.experience, 
    this.education
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent, 
        elevation: 0, 
        iconTheme: const IconThemeData(color: Colors.white)
      ),
      extendBodyBehindAppBar: true,
      body: Column(
        children: [
          // Header & Avatar 
          Container(
  height: 200,
  width: double.infinity,
  decoration: const BoxDecoration(
    image: DecorationImage(
      image: NetworkImage(
        'https://images.unsplash.com/photo-1518791841217-8f162f1e1131?w=1200',
      ),
      fit: BoxFit.cover,
    ),
  ),
  child: Center(
    child: Transform.translate(
      offset: const Offset(0, 80),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white,
            width: 4,
          ),
        ),
        child: const CircleAvatar(
          radius: 60,
          backgroundImage: NetworkImage(
            'https://images.unsplash.com/photo-1574158622682-e40e69881006?w=500',
          ),
        ),
      ),
    ),
  ),
),
const SizedBox(height: 70),

        
          Text(
            (nama == null || nama!.isEmpty) ? "Winda Ningsih" : nama!,
            style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.blueGrey),
          ),
          const Text("Jakarta, Indonesia", style: TextStyle(color: Colors.grey)),

          const SizedBox(height: 20),

          // (Project & Followers)
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildStatItem("Project", "25"),
                  _buildStatItem("Followers", "3109"),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Tombol Summary CV
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("CV Detail Summary"),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Skills: ${skills ?? '-'}"),
                        const Divider(),
                        Text("Experience: ${experience ?? '-'}"),
                        const Divider(),
                        Text("Education: ${education ?? '-'}"),
                      ],
                    ),
                    actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text("Tutup"))],
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.blueAccent.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.blueAccent),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.description, color: Colors.blueAccent),
                    SizedBox(width: 15),
                    Text("Lihat Summary CV", style: TextStyle(fontWeight: FontWeight.bold)),
                    Spacer(),
                    Icon(Icons.touch_app, color: Colors.blueAccent),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String title, String value) {
    return Column(
      children: [
        Text(title, style: const TextStyle(color: Colors.blueAccent, fontSize: 18, fontWeight: FontWeight.bold)),
        Text(value, style: const TextStyle(fontSize: 18)),
      ],
    );
  }
}
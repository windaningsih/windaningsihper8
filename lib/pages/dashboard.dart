import 'package:flutter/material.dart';
import '../pertemuan/pertemuan6.dart';
import '../pertemuan/pertemuan7.dart';
import '../pertemuan/pertemuan5.dart';
import '../pertemuan/pertemuan8.dart';

import 'profile.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [const DashboardContent(), const ProfilePage()];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_stories), // Icon buku untuk menu materi
            label: 'Materi',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_pin),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

class DashboardContent extends StatelessWidget {
  const DashboardContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Mobile Programming',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Menu Latihan",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),
              const SizedBox(height: 5),
              const Text("Pilih materi pertemuan untuk dipraktekkan"),
              const SizedBox(height: 30),

              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: 0.85,
                children: [
                  // PERTEMUAN 5
                  // PERTEMUAN 5
                  _buildMenuCard(
                    context,
                    title: "Pertemuan 5",
                    desc: "Listpage",
                    icon: Icons.auto_stories,
                    color: Colors.blue[600]!,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) =>
                                  const ListPage(), // Memanggil class ListPage di atas
                        ),
                      );
                    },
                  ),
                  // PERTEMUAN 6
                  _buildMenuCard(
                    context,
                    title: "Pertemuan 6",
                    desc: "Checkbox",
                    icon: Icons.auto_stories, // Icon Buku 2
                    color: Colors.orange[600]!,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Pertemuan6(),
                        ),
                      );
                    },
                  ),
                  // PERTEMUAN 7
                  _buildMenuCard(
                    context,
                    title: "Pertemuan 7",
                    desc: "Radiobutton",
                    icon: Icons.auto_stories,
                    color: Colors.teal[600]!,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) =>
                                  const RadiobuttonPage(), // Panggil class ini
                        ),
                      );
                    },
                  ),
                  // PERTEMUAN 8
                  _buildMenuCard(
                    context,
                    title: "Pertemuan 8",
                    desc: "AutoComplete dan Spinner ",
                    icon: Icons.auto_stories, // Icon Buku 4
                    color: Colors.red[600]!,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) =>
                                  const AutocompletespinPage(), // Panggil class ini
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context, {
    required String title,
    required String desc,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.grey.withOpacity(0.2),
          ), // Tambah border tipis
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 55, color: color), // Icon buku lebih besar
            const SizedBox(height: 15),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 5),
            Text(desc, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
          ],
        ),
      ),
    );
  }
}

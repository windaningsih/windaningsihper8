import 'package:flutter/material.dart';
import 'package:flutter_application_1per4/page/beranda_page.dart';
import 'package:flutter_application_1per4/page/profile_page.dart';
import 'package:flutter_application_1per4/page/list_page.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentPage = 0;

  String nama = "Winda Ningsih";
  String skill = "-";
  String exp = "-";
  String edu = "-";

  // Update data profile TANPA pindah halaman
  void updateProfile(String n, String s, String e, String ed) {
    setState(() {
      nama = n;
      skill = s;
      exp = e;
      edu = ed;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      BerandaPage(onSubmit: updateProfile),

      ProfilePage(
        nama: nama,
        skills: skill,
        experience: exp,
        education: edu,
      ),

      ListPage(),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: pages[currentPage],

        bottomNavigationBar: SalomonBottomBar(
          currentIndex: currentPage,
          onTap: (i) {
            setState(() {
              currentPage = i;
            });
          },
          items: [
            SalomonBottomBarItem(
              icon: const Icon(Icons.home),
              title: const Text("Beranda"),
              selectedColor: Colors.blue,
            ),

            SalomonBottomBarItem(
              icon: const Icon(Icons.person),
              title: const Text("Profile"),
              selectedColor: Colors.blue,
            ),

            SalomonBottomBarItem(
              icon: const Icon(Icons.list),
              title: const Text("List"),
              selectedColor: Colors.blue,
            ),
          ],
        ),
      ),
    );
  }
}
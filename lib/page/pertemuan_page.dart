import 'package:flutter/material.dart';
// Import file tempat class Pertemuan didefinisikan
import 'package:flutter_application_1per4/page/list_page.dart'; 

class PertemuanPage extends StatelessWidget {
  final Pertemuan pertemuan;

  // Gunakan format constructor yang lebih simpel
  const PertemuanPage({super.key, required this.pertemuan});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Sesuaikan dengan nama field di class Pertemuan (title / tittle)
        title: Text(pertemuan.title), 
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0), // Tambahkan padding agar teks tidak nempel ke pinggir
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              pertemuan.subtitle, // Sesuaikan (subtitle / Subtitle)
              style: const TextStyle(
                fontSize: 20, 
                fontWeight: FontWeight.w600, // Harus pakai FontWeight.
              ),
            ),
          ],
        ),
      ),
    );
  }
}
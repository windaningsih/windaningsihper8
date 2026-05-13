import 'package:flutter/material.dart';
import 'package:flutter_application_1per4/page/pertemuan_page.dart';
import 'package:flutter_application_1per4/page/list_page.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  // Data list pertemuan (Soal UTS nomor 1 juga minta ini)
  final List<Pertemuan> pertemuan = [
    Pertemuan(title: 'Pertemuan 1', subtitle: 'Pengenalan Android'),
    Pertemuan(title: 'Pertemuan 2', subtitle: 'Widget & Button'),
    Pertemuan(title: 'Pertemuan 3', subtitle: 'Activity & Intent'),
    Pertemuan(title: 'Pertemuan 4', subtitle: 'Toast & AlertDialog'),
    Pertemuan(title: 'Pertemuan 5', subtitle: 'ListView'),
    Pertemuan(title: 'Pertemuan 6', subtitle: 'Checkbox'),
    Pertemuan(title: 'Pertemuan 7', subtitle: 'Radio Button'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("List Pertemuan"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: pertemuan.length,
        itemBuilder: (context, index) {
          final data = pertemuan[index];

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            elevation: 2,
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.blueAccent,
                child: Icon(Icons.list, color: Colors.white),
              ),
              title: Text(
                data.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(data.subtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // Navigasi ke halaman detail (PertemuanPage)
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PertemuanPage(pertemuan: data),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
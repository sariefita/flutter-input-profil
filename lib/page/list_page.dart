import 'package:flutter/material.dart';
import 'package:latihan3/page/pertemuan_page.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  final List<Map<String, String>> materi = const [
    {"title": "Pertemuan 1", "subtitle": "Pengenalan Android"},
    {"title": "Pertemuan 2", "subtitle": "Widget & Button"},
    {"title": "Pertemuan 3", "subtitle": "Activity & Intent"},
    {"title": "Pertemuan 4", "subtitle": "Toast & AlertDialog"},
    {"title": "Pertemuan 5", "subtitle": "ListView"},
    {"title": "Pertemuan 6", "subtitle": "Checkbox"},
    {"title": "Pertemuan 7", "subtitle": "Radio Button"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], 
      appBar: AppBar(
        title: const Text(
          "List Pertemuan",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue, 
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: materi.length,
        itemBuilder: (context, i) {
          return Card(
            color: Colors.white,
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: const Icon(
                Icons.list,
                color: Colors.blue, 
              ),
              title: Text(
                materi[i]['title']!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                materi[i]['subtitle']!,
                style: TextStyle(color: Colors.grey[600]), 
              ),
              trailing: const Icon(
                Icons.chevron_right,
                color: Colors.blue,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (c) => PertemuanPage(
                      pertemuan: Pertemuan(
                        title: materi[i]['title']!,
                        subtitle: materi[i]['subtitle']!,
                      ),
                    ),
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

class Pertemuan {
  final String title;
  final String subtitle;

  Pertemuan({
    required this.title,
    required this.subtitle,
  });
}
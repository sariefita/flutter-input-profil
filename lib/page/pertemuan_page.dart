import 'package:flutter/material.dart';
import 'package:latihan3/page/list_page.dart'; 

class PertemuanPage extends StatelessWidget {
  final Pertemuan pertemuan; 

  const PertemuanPage({super.key, required this.pertemuan});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(pertemuan.title)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0), 
            child: Text(
              pertemuan.subtitle,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
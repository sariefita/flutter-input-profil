import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'package:latihan3/page/beranda_page.dart';
import 'package:latihan3/page/list_page.dart';
import 'package:latihan3/page/profile_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _currentPage = 0;
  String _summary = "Belum ada summary";
  String _experience = "Belum ada pengalaman";

  void _updateData(String summary, String experience) {
    setState(() {
      _summary = summary;
      _experience = experience;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      BerandaPage(onSave: _updateData),
      const ListPage(),
      ProfilePage(summary: _summary, experience: _experience),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: Scaffold(
        body: pages[_currentPage],
        bottomNavigationBar: SalomonBottomBar(
          currentIndex: _currentPage,
          onTap: (i) => setState(() => _currentPage = i),
          items: [
            SalomonBottomBarItem(icon: const Icon(Icons.home), title: const Text("Home"), selectedColor: const Color.fromARGB(255, 33, 47, 243)),
            SalomonBottomBarItem(icon: const Icon(Icons.list), title: const Text("Materi"), selectedColor: const Color.fromARGB(255, 33, 47, 243)),
            SalomonBottomBarItem(icon: const Icon(Icons.person), title: const Text("Profil"), selectedColor:const Color.fromARGB(255, 33, 47, 243)),
          ],
        ),
      ),
    );
  }
}
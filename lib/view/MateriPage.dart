import 'package:flutter/material.dart';

class MateriPage extends StatelessWidget {
  final String namaMK;

  const MateriPage({super.key, required this.namaMK});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Materi $namaMK"),
      ),
      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Text(
          "Materi Pemrograman Mobile:\n\n"
          "- Pengenalan Flutter\n"
          "- Widget & Layout\n"
          "- State Management\n"
          "- Navigation\n\n"
          "Materi ini membantu mahasiswa memahami dasar pengembangan aplikasi mobile menggunakan Flutter.",
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
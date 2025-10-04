import 'package:flutter/material.dart';

class DetailKhsScreen extends StatelessWidget {
  final int semester;

  const DetailKhsScreen({super.key, required this.semester});

  @override
  Widget build(BuildContext context) {
    // contoh data dummy, nanti bisa diganti dari database / API
    final List<Map<String, String>> mataKuliah = [
      {"nama": "Algoritma Pemrogramman", "nilai": "A"},
      {"nama": "Kalkulus 1", "nilai": "B"},
      {"nama": "Arsitektur dan Organisasi Komputer", "nilai": "A"},
      {"nama": "Pengantar Teknologi Informasi", "nilai": "B"},
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: Text(
          "Detail KHS",
          style: const TextStyle(color: Colors.black),
        ),
      ),
      body: ListView.builder(
        itemCount: mataKuliah.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(mataKuliah[index]["nama"]!),
            trailing: Text(
              mataKuliah[index]["nilai"]!,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
          );
        },
      ),
    );
  }
}
import 'package:flutter/material.dart';

class KrsDetailScreen extends StatelessWidget {
  final int semester;
  const KrsDetailScreen({super.key, required this.semester});

  @override
  Widget build(BuildContext context) {
    // contoh data dummy per semester
    final Map<int, List<Map<String, String>>> krsData = {
      7: [
        {
          "matkul": "Mobile Programming",
          "jadwal": "Senin, 08:30 - 10:30 WIB",
          "ruang": "Ruang A12.7",
          "dosen": "Syepyr Maulana Husain, S.Kom, MTI",
        },
        {
          "matkul": "Analisis dan Perancangan Sistem Informasi",
          "jadwal": "Selasa, 09:25 - 11:00 WIB",
          "ruang": "Ruang A12.7",
          "dosen": "Yani Sugiani, M.Kom",
        },
      ],
    };

    final List<Map<String, String>> data = krsData[semester] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail KRS", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: data.length,
        itemBuilder: (context, index) {
          final item = data[index];
          final gradientColors = index % 2 == 0
              ? [const Color(0xFF3DB2FF), const Color(0xFF5D54A4)]
              : [const Color(0xFFFF6B6B), const Color(0xFFFFD93D)];

          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: gradientColors),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(
                  radius: 24,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, color: Colors.orange, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item["matkul"] ?? "",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "${item["jadwal"]} • ${item["ruang"]}",
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item["dosen"] ?? "",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

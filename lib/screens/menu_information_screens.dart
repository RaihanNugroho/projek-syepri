import 'package:flutter/material.dart';

class MenuInformationScreen extends StatelessWidget {
  const MenuInformationScreen({super.key});

  // contoh data dummy
  final List<Map<String, String>> items = const [
    {
      'title': 'Informasi 2',
      'date': '20 Oktober 2025',
      'content':
          'Diberitahukan kepada seluruh mahasiswa Fakultas Teknik bahwa perkuliahan untuk mata kuliah Praktikum Pemrograman Web akan dialihkan ke ruang Laboratorium Komputer 2 mulai tanggal 20 Oktober 2025. Perubahan ini dilakukan untuk mendukung kegiatan praktikum agar lebih optimal dengan fasilitas yang memadai. Mohon kepada mahasiswa yang bersangkutan untuk memperhatikan jadwal terbaru. Terima kasih..',
    },
    {
      'title': 'Informasi 1',
      'date': '15 Oktober 2025',
      'content':
          'Sehubungan dengan persiapan Ujian Tengah Semester (UTS) yang akan dilaksanakan pada tanggal 28 Oktober 2025, diharapkan seluruh mahasiswa segera melunasi administrasi akademik paling lambat tanggal 25 Oktober 2025. Kartu ujian hanya dapat dicetak apabila semua persyaratan telah dipenuhi. Harap menjadi perhatian bersama..',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🔹 Custom AppBar biar sama persis dengan Home
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: SafeArea(
          child: Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // logo + text
                Row(
                  children: const [
                    CircleAvatar(
                      radius: 16,
                      backgroundImage: AssetImage(
                        'lib/assets/images/logo-umt.png',
                      ),
                    ),
                    SizedBox(width: 10),
                    Text(
                      'SIAKAD FT',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                // actions (notif + profile)
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.notifications, color: Colors.blue),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Notifikasi belum tersedia'),
                          ),
                        );
                      },
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.account_circle,
                        color: Colors.blue,
                      ),
                      onPressed: () => Navigator.pushNamed(context, '/profile'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),

            // list informasi
            Expanded(
              child: ListView.separated(
                itemCount: items.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final it = items[index];
                  return ListTile(
                    title: Text(it['title'] ?? ''),
                    subtitle: Text(
                      it['date'] ?? '',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        '/detail-information',
                        arguments: {
                          'title': it['title'],
                          'date': it['date'],
                          'content': it['content'],
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ========== APPBAR ==========
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          titleSpacing: 20,
          title: Row(
            children: [
              const CircleAvatar(
                backgroundImage: AssetImage("lib/assets/images/logo-umt.png"),
                radius: 18,
              ),
              const SizedBox(width: 10),
              const Text(
                "SIAKAD FT",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.notifications, color: Colors.blue),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Halaman Notifikasi belum tersedia"),
                  ),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.account_circle, color: Colors.blue),
              onPressed: () {
                Navigator.pushNamed(context, '/profile');
              },
            ),
          ],
        ),
      ),

      // ========== BODY ==========
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Tombol menu
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: buildMenuButton(context, "Informasi"),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: buildMenuButton(context, "Kartu Rencana Studi"),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: buildMenuButton(context, "Hasil Studi"),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: buildMenuButton(context, "Pembayaran"),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: buildMenuButton(context, "Tugas Akhir"),
                ),
                const SizedBox(height: 20),

                // Tombol logout
              ],
            ),
          ),

          // Gambar gedung di bawah
          Align(
            alignment: Alignment.centerLeft, // mepet ke kiri
            child: Image.asset(
              "lib/assets/images/home.png",
              fit: BoxFit.contain,
              height: 497,
            ),
          ),
        ],
      ),
    );
  }

  // Custom widget tombol (harus ada context biar bisa navigasi)
  Widget buildMenuButton(BuildContext context, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: ElevatedButton(
        onPressed: () {
          switch (title) {
            case "Informasi":
              Navigator.pushNamed(context, '/menu-information');
              break;
            case "Kartu Rencana Studi":
              Navigator.pushNamed(context, '/krs');
              break;
            case "Hasil Studi":
              Navigator.pushNamed(context, '/hasil-studi');
              break;
            case "Pembayaran":
              Navigator.pushNamed(context, '/menu-pembayaran');
              break;
            case "Tugas Akhir":
              Navigator.pushNamed(context, '/menu-tugas-akhir');
            default:
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('$title belum tersedia')));
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.amber,
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        ),
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

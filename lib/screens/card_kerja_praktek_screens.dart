import 'package:flutter/material.dart';

class CardKerjaPraktekScreen extends StatelessWidget {
  const CardKerjaPraktekScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          automaticallyImplyLeading: false,
          titleSpacing: 0,
          title: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: CircleAvatar(
                  backgroundImage: AssetImage("lib/assets/images/logo-umt.png"),
                  radius: 18,
                ),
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
              onPressed: () {
                Navigator.pushNamed(context, '/profile');
              },
              icon: const Icon(Icons.account_circle, color: Colors.blue),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Card Biru (Kerja Praktek)
            // 🔹 Card Biru (Kerja Praktek) yang bisa diklik
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, '/detail-pembayaran');
              },
              child: Container(
                width: double.infinity,
                height: 158,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    colors: [Colors.blue.shade800, Colors.blue.shade400],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // 🔹 Text di kiri
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text(
                            "Kerja Praktek",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            "Status Progress",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            "DAFTAR JUDUL",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ],
                      ),

                      // 🔹 Gambar dekorasi kanan
                      Image.asset(
                        "lib/assets/images/bg-1.png",
                        width: 202,
                        height: 158,
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // 🔹 Isi Detail
            const SizedBox(height: 12),
            _buildDetail(
              "JUDUL KERJA PRAKTEK",
              "Analisa dan Perancangan Aplikasi Sistem Akademik Berbasis Mobile",
            ),
            _buildDetail(
              "TEMPAT PENELITIAN",
              "Fakultas Teknik Universitas Muhammadiyah Tangerang",
            ),
            _buildDetail(
              "ALAMAT PENELITIAN",
              "Jl. Perintis Kemerdekaan No. 1, Cikokol, Tangerang 15117",
            ),
            _buildDetail("PEMBIMBING", "Syepry Maulana Husain, S.Kom., M.TI"),

            const SizedBox(height: 16),
            const Divider(thickness: 1, color: Colors.grey),

            // 🔹 Step Progress
            const SizedBox(height: 12),
            _buildStepItem(
              iconPath: "lib/assets/images/bookmark_added.png",
              title: "Pendaftaran Judul",
              date: "28-10-2024",
              isCompleted: true,
            ),
            _buildStepItem(
              iconPath: "lib/assets/images/credit_score.png",
              title: "Verifikasi Keuangan",
              date: "02-11-2024",
              isCompleted: true,
            ),
            _buildStepItem(
              iconPath: "lib/assets/images/rule.png",
              title: "Verifikasi Akademik",
              date: "02-11-2024",
              isCompleted: false,
            ),
            _buildStepItem(
              iconPath: "lib/assets/images/account_child.png",
              title: "Penentuan Pembimbing",
              date: "02-11-2024",
              isCompleted: false,
            ),
            _buildStepItem(
              iconPath: "lib/assets/images/co_present.png",
              title: "Verifikasi Akademik",
              date: "02-11-2024",
              isCompleted: false,
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Widget detail info
  Widget _buildDetail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }

  // 🔹 Widget tiap step
  Widget _buildStepItem({
    required String iconPath,
    required String title,
    required String date,
    required bool isCompleted,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon kiri
          Image.asset(iconPath, height: 24),
          const SizedBox(width: 12),

          // Teks + tanggal
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: isCompleted ? Colors.black : Colors.grey,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  date,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),

          // Checklist kanan
          Icon(
            isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
            color: isCompleted ? Colors.green : Colors.grey,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class MenuTugasAkhirScreen extends StatelessWidget {
  const MenuTugasAkhirScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // 🔹 Custom Header (Logo + Title + Icon)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset("lib/assets/images/logo-umt.png", height: 32),
                      const SizedBox(width: 8),
                      const Text(
                        "SIAKAD FT",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.notifications,
                          color: Colors.blue,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/profile');
                        },
                        icon: const Icon(
                          Icons.account_circle,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 🔹 Isi Card Menu
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildCard(
                      context: context,
                      title: "Kerja Praktek",
                      gradient: [Colors.blue.shade800, Colors.blue.shade400],
                      image: "lib/assets/images/bg-1.png",
                      onTap: () {
                        Navigator.pushNamed(context, '/card-kerja-praktek');
                      },
                    ),
                    const SizedBox(height: 16),
                    _buildCard(
                      context: context,
                      title: "Skripsi",
                      gradient: [
                        Colors.orange.shade700,
                        Colors.orange.shade400,
                      ],
                      image: "lib/assets/images/bg-2.png",
                      onTap: () {
                        Navigator.pushNamed(context, '/card-skripsi');
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard({
    required BuildContext context,
    required String title,
    required List<Color> gradient,
    required String image,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Center(
        child: Container(
          width: 360,
          height: 158,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: gradient,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // 🔹 Kiri: Teks
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

                // 🔹 Kanan: Gambar dekorasi
                Image.asset(image, width: 202, height: 158, fit: BoxFit.fill),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

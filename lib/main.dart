import 'package:flutter/material.dart';
import 'screens/login_screens.dart';
import 'screens/home_screens.dart';
import 'screens/register_screens.dart';
import 'screens/forgot_password_screens.dart';
import 'screens/profile_screens.dart';
import 'screens/change_password_screens.dart';
import 'screens/menu_information_screens.dart';
import 'screens/detail_information_screens.dart';
import 'screens/krs_screens.dart';
import 'screens/krs_detail_screens.dart';
import 'screens/hasil_studi_screens.dart';
import 'screens/detail_khs_screens.dart';
import 'screens/menu_pembayaran_screens.dart';
import 'screens/detail_pembayaran_screens.dart';
import 'screens/menu_tugas_akhir_screens.dart';
import 'screens/card_kerja_praktek_screens.dart';
import 'screens/card_skripsi_screens.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const primaryColor = Color(0xFFFFA000);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SIAKAD FTUMT',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: primaryColor,
        colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
        useMaterial3: false,
      ),

      // halaman pertama kali dibuka
      initialRoute: '/login',

      // daftar semua route
      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
        '/register': (context) => const RegisterScreen(),
        '/forgot-password': (context) => const ForgotPasswordScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/change-password': (context) => const ChangePasswordScreen(),
        '/menu-information': (context) => const MenuInformationScreen(),
        '/detail-information': (context) => const DetailInformationScreen(),
        '/krs': (context) => const KrsScreens(),
        '/krs-detail': (context) {
          final args =
              ModalRoute.of(context)!.settings.arguments
                  as Map<String, dynamic>;
          return KrsDetailScreen(semester: args['semester']);
        },
        '/hasil-studi': (context) => const HasilStudiScreen(),
        '/detail-khs': (context) {
          final args = ModalRoute.of(context)!.settings.arguments as int;
          return DetailKhsScreen(semester: args);
        },
        '/menu-pembayaran': (context) => const MenuPembayaranScreen(),
        '/detail-pembayaran': (context) => const DetailPembayaranScreen(),
        '/menu-tugas-akhir': (context) => const MenuTugasAkhirScreen(),
        '/card-kerja-praktek': (context) => const CardKerjaPraktekScreen(),
        '/card-skripsi': (context) => const CardSkripsiScreen(),
      },
    );
  }
}

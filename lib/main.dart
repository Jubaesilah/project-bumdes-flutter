import 'package:flutter/material.dart';
import 'views/auth/login.dart';
import 'views/auth/register.dart';
import 'views/dashboard.dart';
import 'views/perikanan/list_produk.dart' as perikanan_list;
import 'views/perikanan/form_produk.dart' as perikanan_form;
import 'views/ayam_petelur/list_produk.dart' as ayam_list;
import 'views/ayam_petelur/form_produk.dart' as ayam_form;
import 'views/lapangan/list_produk.dart' as lapangan_list;
import 'views/lapangan/form_produk.dart' as lapangan_form;
import 'views/properti/list_produk.dart' as properti_list;
import 'views/properti/form_produk.dart' as properti_form;
import 'views/merchandise/list_produk.dart' as merchandise_list;
import 'views/merchandise/form_produk.dart' as merchandise_form;
import 'views/umkm/list_produk.dart' as umkm_list;
import 'views/umkm/form_produk.dart' as umkm_form;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Bisnis',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/dashboard': (context) => const DashboardPage(),
        '/perikanan/list': (context) => const perikanan_list.ListProdukPage(),
        '/perikanan/form': (context) => const perikanan_form.FormProdukPage(),
        '/ayam_petelur/list': (context) => const ayam_list.ListProdukPage(),
        '/ayam_petelur/form': (context) => const ayam_form.FormProdukPage(),
        '/lapangan/list': (context) => const lapangan_list.ListProdukPage(),
        '/lapangan/form': (context) => const lapangan_form.FormProdukPage(),
        '/properti/list': (context) => const properti_list.ListProdukPage(),
        '/properti/form': (context) => const properti_form.FormProdukPage(),
        '/merchandise/list': (context) => const merchandise_list.ListProdukPage(),
        '/merchandise/form': (context) => const merchandise_form.FormProdukPage(),
        '/umkm/list': (context) => const umkm_list.ListProdukPage(),
        '/umkm/form': (context) => const umkm_form.FormProdukPage(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}

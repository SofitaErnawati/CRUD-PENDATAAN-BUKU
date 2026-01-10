import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:async'; 
import 'login_page.dart'; 

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Perpustakaan Melati',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue.shade900),
        useMaterial3: true,
      ),
      home: const HalamanSplashScreen(),
    );
  }
}

class HalamanSplashScreen extends StatefulWidget {
  const HalamanSplashScreen({super.key});

  @override
  State<HalamanSplashScreen> createState() => _HalamanSplashScreenState();
}

class _HalamanSplashScreenState extends State<HalamanSplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HalamanDashboard()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade900,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.all(10),
              child: Image.asset(
                "assets/images/logo.jpg",
                width: 120,
                height: 120,
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.menu_book_rounded,
                  size: 80,
                  color: Colors.blue,
                ),
              ),
            ),
            const SizedBox(height: 20),
            //judul Aplikasi
            const Text(
              "PERPUSTAKAAN MELATI",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 2,
              ),
            ),          
            const CircularProgressIndicator(
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}

class HalamanDashboard extends StatelessWidget {
  const HalamanDashboard({super.key});

//Google Maps (fitur 2)
  Future<void> _bukaPeta() async {
    final Uri url = Uri.parse('https://www.google.com/maps/search/?api=1&query=Perpustakaan+Melati+Gunungkidul');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Gagal membuka peta');
    }
  }

  //buka Telepon (fitur 2)
  Future<void> _hubungiKami() async {
    final Uri url = Uri.parse('tel:082135717273');
    if (!await launchUrl(url)) {
      throw Exception('Gagal membuka telepon');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("PERPUSTAKAAN MELATI",
            style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.blue.shade900,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HalamanLogin()),
              );
            },
            icon: const Icon(Icons.person_rounded, size: 28),
            tooltip: "Login ",
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              "assets/images/perpus.png",
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  Container(height: 250, color: Colors.grey),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  const Text(
                    "Selamat Datang",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    "Silahkan login untuk meminjam buku.",
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),

                  //deskripsi
                  const ListTile(
                    leading: Icon(Icons.info, color: Colors.blue),
                    title: Text("Tentang Kami"),
                    subtitle: Text(
                      "Perpustakaan Melati hadir sebagai pusat literasi yang nyaman. Kami menyediakan beragam koleksi buku pendidikan, fiksi, dan referensi umum.",
                      textAlign: TextAlign.justify,
                    ),
                  ),
                  const Divider(),

                  //jam Operasional
                  const ListTile(
                    leading: Icon(Icons.access_time, color: Colors.orange),
                    title: Text("Jam Operasional"),
                    subtitle: Text("Senin - Jumat: 08.00 - 16.00 WIB"),
                  ),
                  const Divider(),

                  //lokasi
                  ListTile(
                    leading: const Icon(Icons.map, color: Colors.red),
                    title: const Text("Lokasi (Klik Buka Peta)"),
                    subtitle: const Text(
                        "Gluntung, Patuk, Kec. Patuk, Kabupaten Gunungkidul, Daerah Istimewa Yogyakarta 55862"),
                    trailing: const Icon(Icons.arrow_forward_ios,
                        size: 16, color: Colors.grey),
                    onTap: _bukaPeta,
                  ),
                  const Divider(),

                  //kontak
                  ListTile(
                    leading: const Icon(Icons.phone, color: Colors.green),
                    title: const Text("Hubungi Kami"),
                    subtitle: const Text("0895-0193-1382"),
                    trailing: const Icon(Icons.call,
                        size: 20, color: Colors.green),
                    onTap: _hubungiKami,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
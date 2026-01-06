import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart'; 
import 'peminjaman.dart';
import 'form_peminjaman.dart';
import 'detail_peminjaman.dart';
import 'login_page.dart';

class HalamanList extends StatefulWidget {
  const HalamanList({super.key});
  @override
  State<HalamanList> createState() => _HalamanListState();
}

class _HalamanListState extends State<HalamanList> {
  List<Peminjaman> listData = [];

  @override
  void initState() {
    super.initState();
    _bacaData(); 
  }

  //penyimpanan data
  void _bacaData() async {
    final prefs = await SharedPreferences.getInstance();
    final String? dataString = prefs.getString('data_perpus_melati');
    if (dataString != null) {
      setState(() {
        List<dynamic> dataJson = jsonDecode(dataString);
        listData = dataJson.map((json) => Peminjaman.fromJson(json)).toList();
      });
    }
  }
  void _simpanData() async {
    final prefs = await SharedPreferences.getInstance();
    String dataString = jsonEncode(listData.map((e) => e.toJson()).toList());
    await prefs.setString('data_perpus_melati', dataString);
  }

  //buka form tambah/edit data
  void _bukaForm({Peminjaman? data, int? index}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => FormPeminjaman(dataEdit: data)),
    );

    if (result != null && result is Peminjaman) {
      setState(() {
        if (index != null) {
          listData[index] = result; 
        } else {
          listData.add(result);
        }
        _simpanData(); 
      });
    }
  }

  //hapus data
  void _hapusData(int index) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Hapus Data?"),
        content: Text("Yakin hapus data buku '${listData[index].judulBuku}'?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Batal")),
          TextButton(
            onPressed: () {
              setState(() {
                listData.removeAt(index);
                _simpanData(); 
              });
              Navigator.pop(ctx);
            },
            child: const Text("Hapus", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('is_login'); // Hapus sesi login

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HalamanLogin()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Data Peminjaman"),
        backgroundColor: Colors.blue.shade900,
        foregroundColor: Colors.white,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
            tooltip: "Keluar",
          )
        ],
      ),
      body: listData.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.library_books_rounded, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 10),
                  Text("Belum ada data peminjaman", style: TextStyle(color: Colors.grey[600])),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: listData.length,
              itemBuilder: (context, index) {
                final item = listData[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(15),
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue.shade900,
                      child: const Icon(Icons.book, color: Colors.white),
                    ),
                    title: Text(item.judulBuku, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 5),
                        Text("Peminjam: ${item.namaPeminjam}"),
                        Text("Nomor Telfon: ${item.nomorTelfon}"), 
                        Text("Tgl Pinjam: ${item.tanggalPinjam}", style: const TextStyle(color: Colors.grey)),
                      ],
                    ),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => DetailPeminjaman(data: item)),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.orange),
                          onPressed: () => _bukaForm(data: item, index: index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _hapusData(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue.shade900,
        foregroundColor: Colors.white,
        onPressed: () => _bukaForm(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
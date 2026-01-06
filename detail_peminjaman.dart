import 'package:flutter/material.dart';
import 'peminjaman.dart';

class DetailPeminjaman extends StatelessWidget {
  final Peminjaman data;
  const DetailPeminjaman({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Peminjaman"),
        backgroundColor: Colors.blue.shade900,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Icon(Icons.menu_book_rounded,
                      size: 80, color: Colors.blue.shade900),
                ),
                const SizedBox(height: 20),
                const Divider(),
                _itemDetail("Judul Buku", data.judulBuku),
                _itemDetail("Penulis", data.author),
                _itemDetail("Peminjam", data.namaPeminjam),
                _itemDetail("Nomor Telfon", data.nomorTelfon),
                _itemDetail("Tanggal Pinjam", data.tanggalPinjam),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("KEMBALI"),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _itemDetail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(label,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.grey)),
          ),
          const Text(": "),
          Expanded(
            child: Text(value,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
        ],
      ),
    );
  }
}
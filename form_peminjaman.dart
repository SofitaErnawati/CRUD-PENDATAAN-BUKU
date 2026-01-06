import 'package:flutter/material.dart';
import 'peminjaman.dart';

class FormPeminjaman extends StatefulWidget {
  final Peminjaman? dataEdit;
  const FormPeminjaman({super.key, this.dataEdit});

  @override
  State<FormPeminjaman> createState() => _FormPeminjamanState();
}

class _FormPeminjamanState extends State<FormPeminjaman> {
  final _formKey = GlobalKey<FormState>();
  final _judulController = TextEditingController();
  final _namaController = TextEditingController();
  final _authorController = TextEditingController();
  final _tanggalController = TextEditingController();
  final _teleponController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.dataEdit != null) {
      _judulController.text = widget.dataEdit!.judulBuku;
      _namaController.text = widget.dataEdit!.namaPeminjam;
      _authorController.text = widget.dataEdit!.author;
      _tanggalController.text = widget.dataEdit!.tanggalPinjam;
      _teleponController.text = widget.dataEdit!.nomorTelfon;
    }
  }

  void _simpan() {
    if (_formKey.currentState!.validate()) {
      final dataBaru = Peminjaman(
        judulBuku: _judulController.text,
        namaPeminjam: _namaController.text,
        author: _authorController.text,
        nomorTelfon: _teleponController.text,
        tanggalPinjam: _tanggalController.text,
      );
      Navigator.pop(context, dataBaru);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.dataEdit == null ? "Tambah Data" : "Edit Data"),
        backgroundColor: Colors.blue.shade900,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            TextFormField(
              controller: _judulController,
              decoration: const InputDecoration(
                labelText: "Judul Buku",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.book),
              ),
              validator: (v) => v!.isEmpty ? "Harus diisi" : null,
            ),
            const SizedBox(height: 15),
            TextFormField(
              controller: _authorController,
              decoration: const InputDecoration(
                labelText: "Penulis",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person_outline),
              ),
              validator: (v) => v!.isEmpty ? "Harus diisi" : null,
            ),
            const SizedBox(height: 15),
            TextFormField(
              controller: _namaController,
              decoration: const InputDecoration(
                labelText: "Nama Peminjam",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
              validator: (v) => v!.isEmpty ? "Harus diisi" : null,
            ),
            const SizedBox(height: 15),
            TextFormField(
              controller: _teleponController,
              decoration: const InputDecoration(
                labelText: "Nomor Telfon",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone),
              ),
              keyboardType: TextInputType.phone,
              validator: (v) => v!.isEmpty ? "Harus diisi" : null,
            ),
            const SizedBox(height: 15),
            TextFormField(
              controller: _tanggalController,
              readOnly: true, 
              decoration: const InputDecoration(
                labelText: "Tanggal Pinjam",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.calendar_today),
              ),
              onTap: () async {
                DateTime? pickedDate = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );               
                if (pickedDate != null) {
                  String formattedDate = 
                      "${pickedDate.year}-${pickedDate.month.toString().padLeft(2,'0')}-${pickedDate.day.toString().padLeft(2,'0')}";
                  setState(() {
                    _tanggalController.text = formattedDate;
                  });
                }
              },
              validator: (v) => v!.isEmpty ? "Harus diisi" : null,
            ),
            const SizedBox(height: 30),
            SizedBox(
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade900,
                  foregroundColor: Colors.white,
                ),
                onPressed: _simpan,
                child: const Text("SIMPAN DATA"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
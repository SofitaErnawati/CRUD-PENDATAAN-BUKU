class Peminjaman {
  final String judulBuku;
  final String author;
  final String namaPeminjam;
  final String nomorTelfon;
  final String tanggalPinjam;

  Peminjaman({
    required this.judulBuku,
    required this.author,
    required this.namaPeminjam,
    required this.nomorTelfon,
    required this.tanggalPinjam,
  });

  factory Peminjaman.fromJson(Map<String, dynamic> json) {
    return Peminjaman(
      judulBuku: json['judulBuku'],
      author: json['author'],
      namaPeminjam: json['namaPeminjam'],
      nomorTelfon: json['nomorTelfon'],
      tanggalPinjam: json['tanggalPinjam'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'judulBuku': judulBuku,
      'author': author,
      'namaPeminjam': namaPeminjam,
      'nomorTelfon': nomorTelfon,
      'tanggalPinjam': tanggalPinjam,
    };
  }
}
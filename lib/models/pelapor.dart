class Pelapor {
  final String noKtp;
  final String nama;
  final String alamat;
  final String noTelepon;

  Pelapor({
    required this.noKtp,
    required this.nama,
    required this.alamat,
    required this.noTelepon,
  });

  Map<String, dynamic> toMap() {
    return {
      'no_ktp': noKtp,
      'nama': nama,
      'alamat': alamat,
      'no_telepon': noTelepon,
    };
  }

  factory Pelapor.fromMap(Map<String, dynamic> map) {
    return Pelapor(
      noKtp: map['no_ktp'] ?? '',
      nama: map['nama'] ?? '',
      alamat: map['alamat'] ?? '',
      noTelepon: map['no_telepon'] ?? '',
    );
  }
}

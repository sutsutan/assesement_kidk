class Penyelidikan {
  final String idPenyelidikan;
  final String idPemeriksaan; // FK to Pemeriksaan
  final String idPenyidik; // FK to Penyidik
  final String perkembangan;
  final String barangBukti;
  final DateTime tanggalMulai;

  Penyelidikan({
    required this.idPenyelidikan,
    required this.idPemeriksaan,
    required this.idPenyidik,
    required this.perkembangan,
    required this.barangBukti,
    required this.tanggalMulai,
  });

  Map<String, dynamic> toMap() {
    return {
      'id_penyelidikan': idPenyelidikan,
      'id_pemeriksaan': idPemeriksaan,
      'id_penyidik': idPenyidik,
      'perkembangan': perkembangan,
      'barang_bukti': barangBukti,
      'tanggal_mulai': tanggalMulai.toIso8601String(),
    };
  }

  factory Penyelidikan.fromMap(Map<String, dynamic> map) {
    return Penyelidikan(
      idPenyelidikan: map['id_penyelidikan'] ?? '',
      idPemeriksaan: map['id_pemeriksaan'] ?? '',
      idPenyidik: map['id_penyidik'] ?? '',
      perkembangan: map['perkembangan'] ?? '',
      barangBukti: map['barang_bukti'] ?? '',
      tanggalMulai: DateTime.parse(map['tanggal_mulai']),
    );
  }
}

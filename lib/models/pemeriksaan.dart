class Pemeriksaan {
  final String idPemeriksaan;
  final String noLaporan; // FK to Laporan
  final DateTime tglPemeriksaan;
  final String hasilPemeriksaan;
  final String statusLaporan; // "Dapat Diproses" / "Tidak Dapat Diproses"

  Pemeriksaan({
    required this.idPemeriksaan,
    required this.noLaporan,
    required this.tglPemeriksaan,
    required this.hasilPemeriksaan,
    required this.statusLaporan,
  });

  Map<String, dynamic> toMap() {
    return {
      'id_pemeriksaan': idPemeriksaan,
      'no_laporan': noLaporan,
      'tgl_pemeriksaan': tglPemeriksaan.toIso8601String(),
      'hasil_pemeriksaan': hasilPemeriksaan,
      'status_laporan': statusLaporan,
    };
  }

  factory Pemeriksaan.fromMap(Map<String, dynamic> map) {
    return Pemeriksaan(
      idPemeriksaan: map['id_pemeriksaan'] ?? '',
      noLaporan: map['no_laporan'] ?? '',
      tglPemeriksaan: DateTime.parse(map['tgl_pemeriksaan']),
      hasilPemeriksaan: map['hasil_pemeriksaan'] ?? '',
      statusLaporan: map['status_laporan'] ?? '',
    );
  }
}

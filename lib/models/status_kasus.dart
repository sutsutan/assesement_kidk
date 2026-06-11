class StatusKasus {
  final String idStatus;
  final String idVerifikasi; // FK to Verifikasi
  final String noLaporan; // FK to Laporan
  final String status; // "Dalam Penyelidikan", "Dalam Penyidikan", "Selesai", "Ditutup"
  final DateTime tanggalUpdate;
  final String keterangan;

  StatusKasus({
    required this.idStatus,
    required this.idVerifikasi,
    required this.noLaporan,
    required this.status,
    required this.tanggalUpdate,
    required this.keterangan,
  });

  Map<String, dynamic> toMap() {
    return {
      'id_status': idStatus,
      'id_verifikasi': idVerifikasi,
      'no_laporan': noLaporan,
      'status': status,
      'tanggal_update': tanggalUpdate.toIso8601String(),
      'keterangan': keterangan,
    };
  }

  factory StatusKasus.fromMap(Map<String, dynamic> map) {
    return StatusKasus(
      idStatus: map['id_status'] ?? '',
      idVerifikasi: map['id_verifikasi'] ?? '',
      noLaporan: map['no_laporan'] ?? '',
      status: map['status'] ?? '',
      tanggalUpdate: DateTime.parse(map['tanggal_update']),
      keterangan: map['keterangan'] ?? '',
    );
  }
}

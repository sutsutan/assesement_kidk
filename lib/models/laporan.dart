class Laporan {
  final String noLaporan;
  final String noKtpPelapor; // FK to Pelapor
  final String jenisKriminal;
  final DateTime tanggalLaporan;
  final String uraianKejadian;

  Laporan({
    required this.noLaporan,
    required this.noKtpPelapor,
    required this.jenisKriminal,
    required this.tanggalLaporan,
    required this.uraianKejadian,
  });

  Map<String, dynamic> toMap() {
    return {
      'no_laporan': noLaporan,
      'no_ktp_pelapor': noKtpPelapor,
      'jenis_kriminal': jenisKriminal,
      'tanggal_laporan': tanggalLaporan.toIso8601String(),
      'uraian_kejadian': uraianKejadian,
    };
  }

  factory Laporan.fromMap(Map<String, dynamic> map) {
    return Laporan(
      noLaporan: map['no_laporan'] ?? '',
      noKtpPelapor: map['no_ktp_pelapor'] ?? '',
      jenisKriminal: map['jenis_kriminal'] ?? '',
      tanggalLaporan: DateTime.parse(map['tanggal_laporan']),
      uraianKejadian: map['uraian_kejadian'] ?? '',
    );
  }
}

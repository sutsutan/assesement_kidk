class Verifikasi {
  final String idVerifikasi;
  final String idPenyelidikan; // FK to Penyelidikan
  final DateTime tglVerifikasi;
  final String hasilVerifikasi;
  final String namaKepalaUnit;

  Verifikasi({
    required this.idVerifikasi,
    required this.idPenyelidikan,
    required this.tglVerifikasi,
    required this.hasilVerifikasi,
    required this.namaKepalaUnit,
  });

  Map<String, dynamic> toMap() {
    return {
      'id_verifikasi': idVerifikasi,
      'id_penyelidikan': idPenyelidikan,
      'tgl_verifikasi': tglVerifikasi.toIso8601String(),
      'hasil_verifikasi': hasilVerifikasi,
      'nama_kepala_unit': namaKepalaUnit,
    };
  }

  factory Verifikasi.fromMap(Map<String, dynamic> map) {
    return Verifikasi(
      idVerifikasi: map['id_verifikasi'] ?? '',
      idPenyelidikan: map['id_penyelidikan'] ?? '',
      tglVerifikasi: DateTime.parse(map['tgl_verifikasi']),
      hasilVerifikasi: map['hasil_verifikasi'] ?? '',
      namaKepalaUnit: map['nama_kepala_unit'] ?? '',
    );
  }
}

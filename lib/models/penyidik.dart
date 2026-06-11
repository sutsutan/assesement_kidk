class Penyidik {
  final String idPenyidik;
  final String nama;
  final String pangkat;

  Penyidik({
    required this.idPenyidik,
    required this.nama,
    required this.pangkat,
  });

  Map<String, dynamic> toMap() {
    return {
      'id_penyidik': idPenyidik,
      'nama': nama,
      'pangkat': pangkat,
    };
  }

  factory Penyidik.fromMap(Map<String, dynamic> map) {
    return Penyidik(
      idPenyidik: map['id_penyidik'] ?? '',
      nama: map['nama'] ?? '',
      pangkat: map['pangkat'] ?? '',
    );
  }
}

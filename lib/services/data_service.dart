import '../models/pelapor.dart';
import '../models/laporan.dart';
import '../models/penyidik.dart';
import '../models/pemeriksaan.dart';
import '../models/penyelidikan.dart';
import '../models/verifikasi.dart';
import '../models/status_kasus.dart';

/// Service untuk mengelola semua data sistem pengaduan masyarakat.
/// Menggunakan in-memory storage (List) sebagai penyimpanan data.
class DataService {
  // Singleton pattern
  static final DataService _instance = DataService._internal();
  factory DataService() => _instance;
  DataService._internal() {
    _initSampleData();
  }

  // Data storage
  final List<Pelapor> _pelaporList = [];
  final List<Laporan> _laporanList = [];
  final List<Penyidik> _penyidikList = [];
  final List<Pemeriksaan> _pemeriksaanList = [];
  final List<Penyelidikan> _penyelidikanList = [];
  final List<Verifikasi> _verifikasiList = [];
  final List<StatusKasus> _statusKasusList = [];

  int _laporanCounter = 0;
  int _pemeriksaanCounter = 0;
  int _penyelidikanCounter = 0;
  int _verifikasiCounter = 0;
  int _statusCounter = 0;

  // ==================== PELAPOR ====================
  List<Pelapor> get pelaporList => List.unmodifiable(_pelaporList);

  Pelapor? getPelaporByKtp(String noKtp) {
    try {
      return _pelaporList.firstWhere((p) => p.noKtp == noKtp);
    } catch (_) {
      return null;
    }
  }

  void addPelapor(Pelapor pelapor) {
    _pelaporList.add(pelapor);
  }

  // ==================== LAPORAN ====================
  List<Laporan> get laporanList => List.unmodifiable(_laporanList);

  String generateNoLaporan() {
    _laporanCounter++;
    final now = DateTime.now();
    return 'LP/${_laporanCounter.toString().padLeft(4, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}/POLRES';
  }

  Laporan? getLaporanByNo(String noLaporan) {
    try {
      return _laporanList.firstWhere((l) => l.noLaporan == noLaporan);
    } catch (_) {
      return null;
    }
  }

  List<Laporan> getLaporanByPelapor(String noKtp) {
    return _laporanList.where((l) => l.noKtpPelapor == noKtp).toList();
  }

  void addLaporan(Laporan laporan) {
    _laporanList.add(laporan);
  }

  // ==================== PENYIDIK ====================
  List<Penyidik> get penyidikList => List.unmodifiable(_penyidikList);

  Penyidik? getPenyidikById(String id) {
    try {
      return _penyidikList.firstWhere((p) => p.idPenyidik == id);
    } catch (_) {
      return null;
    }
  }

  void addPenyidik(Penyidik penyidik) {
    _penyidikList.add(penyidik);
  }

  // ==================== PEMERIKSAAN ====================
  List<Pemeriksaan> get pemeriksaanList => List.unmodifiable(_pemeriksaanList);

  String generateIdPemeriksaan() {
    _pemeriksaanCounter++;
    return 'PMR-${_pemeriksaanCounter.toString().padLeft(4, '0')}';
  }

  Pemeriksaan? getPemeriksaanByLaporan(String noLaporan) {
    try {
      return _pemeriksaanList.firstWhere((p) => p.noLaporan == noLaporan);
    } catch (_) {
      return null;
    }
  }

  void addPemeriksaan(Pemeriksaan pemeriksaan) {
    _pemeriksaanList.add(pemeriksaan);
  }

  // ==================== PENYELIDIKAN ====================
  List<Penyelidikan> get penyelidikanList =>
      List.unmodifiable(_penyelidikanList);

  String generateIdPenyelidikan() {
    _penyelidikanCounter++;
    return 'PYD-${_penyelidikanCounter.toString().padLeft(4, '0')}';
  }

  Penyelidikan? getPenyelidikanByPemeriksaan(String idPemeriksaan) {
    try {
      return _penyelidikanList
          .firstWhere((p) => p.idPemeriksaan == idPemeriksaan);
    } catch (_) {
      return null;
    }
  }

  void addPenyelidikan(Penyelidikan penyelidikan) {
    _penyelidikanList.add(penyelidikan);
  }

  // ==================== VERIFIKASI ====================
  List<Verifikasi> get verifikasiList => List.unmodifiable(_verifikasiList);

  String generateIdVerifikasi() {
    _verifikasiCounter++;
    return 'VRF-${_verifikasiCounter.toString().padLeft(4, '0')}';
  }

  Verifikasi? getVerifikasiByPenyelidikan(String idPenyelidikan) {
    try {
      return _verifikasiList
          .firstWhere((v) => v.idPenyelidikan == idPenyelidikan);
    } catch (_) {
      return null;
    }
  }

  void addVerifikasi(Verifikasi verifikasi) {
    _verifikasiList.add(verifikasi);
  }

  // ==================== STATUS KASUS ====================
  List<StatusKasus> get statusKasusList => List.unmodifiable(_statusKasusList);

  String generateIdStatus() {
    _statusCounter++;
    return 'STK-${_statusCounter.toString().padLeft(4, '0')}';
  }

  StatusKasus? getStatusByLaporan(String noLaporan) {
    try {
      final statuses =
          _statusKasusList.where((s) => s.noLaporan == noLaporan).toList();
      if (statuses.isEmpty) return null;
      statuses.sort((a, b) => b.tanggalUpdate.compareTo(a.tanggalUpdate));
      return statuses.first;
    } catch (_) {
      return null;
    }
  }

  List<StatusKasus> getAllStatusByLaporan(String noLaporan) {
    return _statusKasusList.where((s) => s.noLaporan == noLaporan).toList()
      ..sort((a, b) => b.tanggalUpdate.compareTo(a.tanggalUpdate));
  }

  void addStatusKasus(StatusKasus status) {
    _statusKasusList.add(status);
  }

  // ==================== TRACKING KASUS ====================
  /// Mendapatkan informasi lengkap perkembangan kasus berdasarkan nomor laporan
  Map<String, dynamic>? trackKasus(String noLaporan) {
    final laporan = getLaporanByNo(noLaporan);
    if (laporan == null) return null;

    final pelapor = getPelaporByKtp(laporan.noKtpPelapor);
    final pemeriksaan = getPemeriksaanByLaporan(noLaporan);
    final status = getStatusByLaporan(noLaporan);

    Penyelidikan? penyelidikan;
    Verifikasi? verifikasi;
    Penyidik? penyidik;

    if (pemeriksaan != null) {
      penyelidikan =
          getPenyelidikanByPemeriksaan(pemeriksaan.idPemeriksaan);
      if (penyelidikan != null) {
        penyidik = getPenyidikById(penyelidikan.idPenyidik);
        verifikasi =
            getVerifikasiByPenyelidikan(penyelidikan.idPenyelidikan);
      }
    }

    return {
      'laporan': laporan,
      'pelapor': pelapor,
      'pemeriksaan': pemeriksaan,
      'penyelidikan': penyelidikan,
      'penyidik': penyidik,
      'verifikasi': verifikasi,
      'status': status,
      'riwayat_status': getAllStatusByLaporan(noLaporan),
    };
  }

  // ==================== SAMPLE DATA ====================
  void _initSampleData() {
    // Sample Penyidik
    _penyidikList.addAll([
      Penyidik(
          idPenyidik: 'PYD-001',
          nama: 'IPTU Budi Santoso',
          pangkat: 'Inspektur Polisi Satu'),
      Penyidik(
          idPenyidik: 'PYD-002',
          nama: 'AIPDA Siti Rahayu',
          pangkat: 'Ajun Inspektur Polisi Dua'),
      Penyidik(
          idPenyidik: 'PYD-003',
          nama: 'BRIPKA Andi Wijaya',
          pangkat: 'Brigadir Polisi Kepala'),
    ]);

    // Sample Pelapor
    addPelapor(Pelapor(
      noKtp: '3201010101010001',
      nama: 'Ahmad Fauzi',
      alamat: 'Jl. Merdeka No. 10, Kota Maju',
      noTelepon: '081234567890',
    ));

    // Sample Laporan
    _laporanCounter = 1;
    addLaporan(Laporan(
      noLaporan: 'LP/0001/06/2026/POLRES',
      noKtpPelapor: '3201010101010001',
      jenisKriminal: 'Pencurian',
      tanggalLaporan: DateTime(2026, 6, 1),
      uraianKejadian:
          'Kehilangan sepeda motor Honda Vario 125 warna putih di parkiran Pasar Kota Maju pada tanggal 31 Mei 2026 sekitar pukul 10.00 WIB.',
    ));

    // Sample Pemeriksaan
    _pemeriksaanCounter = 1;
    addPemeriksaan(Pemeriksaan(
      idPemeriksaan: 'PMR-0001',
      noLaporan: 'LP/0001/06/2026/POLRES',
      tglPemeriksaan: DateTime(2026, 6, 2),
      hasilPemeriksaan:
          'Laporan memenuhi syarat untuk diproses lebih lanjut. Bukti awal berupa CCTV tersedia.',
      statusLaporan: 'Dapat Diproses',
    ));

    // Sample Penyelidikan
    _penyelidikanCounter = 1;
    addPenyelidikan(Penyelidikan(
      idPenyelidikan: 'PYD-0001',
      idPemeriksaan: 'PMR-0001',
      idPenyidik: 'PYD-001',
      perkembangan:
          'Telah dilakukan pemeriksaan CCTV dan ditemukan pelaku bermotor hitam. Penyelidikan masih berjalan.',
      barangBukti: 'Rekaman CCTV, Kunci motor duplikat',
      tanggalMulai: DateTime(2026, 6, 3),
    ));

    // Sample Status
    _statusCounter = 1;
    addStatusKasus(StatusKasus(
      idStatus: 'STK-0001',
      idVerifikasi: '',
      noLaporan: 'LP/0001/06/2026/POLRES',
      status: 'Dalam Penyelidikan',
      tanggalUpdate: DateTime(2026, 6, 3),
      keterangan: 'Kasus sedang dalam tahap penyelidikan oleh penyidik.',
    ));
  }
}

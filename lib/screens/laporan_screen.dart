import 'package:flutter/material.dart';
import '../models/pelapor.dart';
import '../models/laporan.dart';
import '../services/data_service.dart';

class LaporanScreen extends StatefulWidget {
  const LaporanScreen({super.key});

  @override
  State<LaporanScreen> createState() => _LaporanScreenState();
}

class _LaporanScreenState extends State<LaporanScreen> {
  final DataService _dataService = DataService();
  final _formKey = GlobalKey<FormState>();

  final _ktpController = TextEditingController();
  final _namaController = TextEditingController();
  final _alamatController = TextEditingController();
  final _teleponController = TextEditingController();

  String _jenisKriminal = 'Pencurian';
  final _uraianController = TextEditingController();

  bool _isSubmitted = false;
  String _noLaporan = '';

  final List<String> _jenisKriminalOptions = [
    'Pencurian',
    'Penipuan',
    'Kehilangan Barang',
    'Penganiayaan',
    'Perusakan',
    'Lainnya',
  ];

  @override
  void dispose() {
    _ktpController.dispose();
    _namaController.dispose();
    _alamatController.dispose();
    _teleponController.dispose();
    _uraianController.dispose();
    super.dispose();
  }

  void _submitLaporan() {
    if (!_formKey.currentState!.validate()) return;

    Pelapor? existingPelapor = _dataService.getPelaporByKtp(_ktpController.text);
    if (existingPelapor == null) {
      _dataService.addPelapor(Pelapor(
        noKtp: _ktpController.text,
        nama: _namaController.text,
        alamat: _alamatController.text,
        noTelepon: _teleponController.text,
      ));
    }

    final noLaporan = _dataService.generateNoLaporan();
    _dataService.addLaporan(Laporan(
      noLaporan: noLaporan,
      noKtpPelapor: _ktpController.text,
      jenisKriminal: _jenisKriminal,
      tanggalLaporan: DateTime.now(),
      uraianKejadian: _uraianController.text,
    ));

    setState(() {
      _isSubmitted = true;
      _noLaporan = noLaporan;
    });
  }

  void _resetForm() {
    setState(() {
      _isSubmitted = false;
      _noLaporan = '';
      _ktpController.clear();
      _namaController.clear();
      _alamatController.clear();
      _teleponController.clear();
      _uraianController.clear();
      _jenisKriminal = 'Pencurian';
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isSubmitted) {
      return Scaffold(
        appBar: AppBar(title: const Text('Buat Laporan Baru')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.check_circle, size: 64, color: Colors.green),
                const SizedBox(height: 16),
                const Text('Laporan Berhasil Dibuat!',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                const Text('Nomor Laporan Anda:'),
                SelectableText(_noLaporan,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: _resetForm,
                  child: const Text('Buat Laporan Baru'),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Kembali ke Beranda'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Buat Laporan Baru')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Data Pelapor',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextFormField(
              controller: _ktpController,
              decoration: const InputDecoration(labelText: 'Nomor KTP'),
              validator: (value) => value == null || value.isEmpty ? 'Wajib diisi' : null,
            ),
            TextFormField(
              controller: _namaController,
              decoration: const InputDecoration(labelText: 'Nama Lengkap'),
              validator: (value) => value == null || value.isEmpty ? 'Wajib diisi' : null,
            ),
            TextFormField(
              controller: _alamatController,
              decoration: const InputDecoration(labelText: 'Alamat'),
              validator: (value) => value == null || value.isEmpty ? 'Wajib diisi' : null,
            ),
            TextFormField(
              controller: _teleponController,
              decoration: const InputDecoration(labelText: 'Nomor Telepon'),
              validator: (value) => value == null || value.isEmpty ? 'Wajib diisi' : null,
            ),
            const SizedBox(height: 24),
            const Text('Data Laporan',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            DropdownButtonFormField<String>(
              initialValue: _jenisKriminal,
              decoration: const InputDecoration(labelText: 'Jenis Tindak Kriminal'),
              items: _jenisKriminalOptions
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (value) {
                if (value != null) setState(() => _jenisKriminal = value);
              },
            ),
            TextFormField(
              controller: _uraianController,
              decoration: const InputDecoration(labelText: 'Uraian Kejadian'),
              maxLines: 3,
              validator: (value) => value == null || value.isEmpty ? 'Wajib diisi' : null,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submitLaporan,
                child: const Text('Kirim Laporan'),
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }
}

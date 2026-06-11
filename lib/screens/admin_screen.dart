import 'package:flutter/material.dart';
import '../models/pemeriksaan.dart';
import '../models/penyelidikan.dart';
import '../models/verifikasi.dart';
import '../models/status_kasus.dart';
import '../services/data_service.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final DataService _dataService = DataService();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Panel Admin'),
        ),
        body: Column(
          children: [
          const TabBar(
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.grey,
            isScrollable: true,
            tabs: [
              Tab(text: 'Pemeriksaan'),
              Tab(text: 'Penyelidikan'),
              Tab(text: 'Verifikasi'),
              Tab(text: 'Status Kasus'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                _buildPemeriksaanTab(),
                _buildPenyelidikanTab(),
                _buildVerifikasiTab(),
                _buildStatusKasusTab(),
              ],
            ),
          ),
        ],
      ),
      ),
    );
  }

  Widget _buildPemeriksaanTab() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        ElevatedButton(
          onPressed: () => _showPemeriksaanDialog(),
          child: const Text('Tambah Pemeriksaan'),
        ),
        const SizedBox(height: 16),
        ..._dataService.pemeriksaanList.map((p) => ListTile(
              title: Text('ID: ${p.idPemeriksaan} - Lap: ${p.noLaporan}'),
              subtitle: Text('Status: ${p.statusLaporan}\nHasil: ${p.hasilPemeriksaan}'),
            )),
      ],
    );
  }

  void _showPemeriksaanDialog() {
    final noLaporanCtrl = TextEditingController();
    final hasilCtrl = TextEditingController();
    String statusLaporan = 'Dapat Diproses';

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tambah Pemeriksaan'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: noLaporanCtrl, decoration: const InputDecoration(labelText: 'No Laporan')),
            TextField(controller: hasilCtrl, decoration: const InputDecoration(labelText: 'Hasil Pemeriksaan')),
            DropdownButtonFormField<String>(
              initialValue: statusLaporan,
              items: ['Dapat Diproses', 'Tidak Dapat Diproses'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) { if (v != null) statusLaporan = v; },
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          TextButton(
            onPressed: () {
              _dataService.addPemeriksaan(Pemeriksaan(
                idPemeriksaan: _dataService.generateIdPemeriksaan(),
                noLaporan: noLaporanCtrl.text,
                tglPemeriksaan: DateTime.now(),
                hasilPemeriksaan: hasilCtrl.text,
                statusLaporan: statusLaporan,
              ));
              Navigator.pop(ctx);
              setState(() {});
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  Widget _buildPenyelidikanTab() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        ElevatedButton(
          onPressed: () => _showPenyelidikanDialog(),
          child: const Text('Tambah Penyelidikan'),
        ),
        const SizedBox(height: 16),
        ..._dataService.penyelidikanList.map((p) => ListTile(
              title: Text('ID: ${p.idPenyelidikan} - Pemeriksaan: ${p.idPemeriksaan}'),
              subtitle: Text('Perkembangan: ${p.perkembangan}'),
            )),
      ],
    );
  }

  void _showPenyelidikanDialog() {
    final idPemeriksaanCtrl = TextEditingController();
    final perkembanganCtrl = TextEditingController();
    final barangBuktiCtrl = TextEditingController();
    String? selectedPenyidik;
    final penyidikList = _dataService.penyidikList;
    if (penyidikList.isNotEmpty) selectedPenyidik = penyidikList.first.idPenyidik;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tambah Penyelidikan'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: idPemeriksaanCtrl, decoration: const InputDecoration(labelText: 'ID Pemeriksaan')),
            DropdownButtonFormField<String>(
              initialValue: selectedPenyidik,
              items: penyidikList.map((p) => DropdownMenuItem(value: p.idPenyidik, child: Text(p.nama))).toList(),
              onChanged: (v) { if (v != null) selectedPenyidik = v; },
            ),
            TextField(controller: perkembanganCtrl, decoration: const InputDecoration(labelText: 'Perkembangan')),
            TextField(controller: barangBuktiCtrl, decoration: const InputDecoration(labelText: 'Barang Bukti')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          TextButton(
            onPressed: () {
              if (selectedPenyidik != null) {
                _dataService.addPenyelidikan(Penyelidikan(
                  idPenyelidikan: _dataService.generateIdPenyelidikan(),
                  idPemeriksaan: idPemeriksaanCtrl.text,
                  idPenyidik: selectedPenyidik!,
                  perkembangan: perkembanganCtrl.text,
                  barangBukti: barangBuktiCtrl.text,
                  tanggalMulai: DateTime.now(),
                ));
                Navigator.pop(ctx);
                setState(() {});
              }
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  Widget _buildVerifikasiTab() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        ElevatedButton(
          onPressed: () => _showVerifikasiDialog(),
          child: const Text('Tambah Verifikasi'),
        ),
        const SizedBox(height: 16),
        ..._dataService.verifikasiList.map((v) => ListTile(
              title: Text('ID: ${v.idVerifikasi} - Penyelidikan: ${v.idPenyelidikan}'),
              subtitle: Text('Hasil: ${v.hasilVerifikasi}'),
            )),
      ],
    );
  }

  void _showVerifikasiDialog() {
    final idPenyelidikanCtrl = TextEditingController();
    final hasilCtrl = TextEditingController();
    final kepalaUnitCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tambah Verifikasi'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: idPenyelidikanCtrl, decoration: const InputDecoration(labelText: 'ID Penyelidikan')),
            TextField(controller: kepalaUnitCtrl, decoration: const InputDecoration(labelText: 'Kepala Unit')),
            TextField(controller: hasilCtrl, decoration: const InputDecoration(labelText: 'Hasil Verifikasi')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          TextButton(
            onPressed: () {
              _dataService.addVerifikasi(Verifikasi(
                idVerifikasi: _dataService.generateIdVerifikasi(),
                idPenyelidikan: idPenyelidikanCtrl.text,
                tglVerifikasi: DateTime.now(),
                hasilVerifikasi: hasilCtrl.text,
                namaKepalaUnit: kepalaUnitCtrl.text,
              ));
              Navigator.pop(ctx);
              setState(() {});
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusKasusTab() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        ElevatedButton(
          onPressed: () => _showStatusKasusDialog(),
          child: const Text('Update Status'),
        ),
        const SizedBox(height: 16),
        ..._dataService.statusKasusList.map((s) => ListTile(
              title: Text('Laporan: ${s.noLaporan} - ${s.status}'),
              subtitle: Text(s.keterangan),
            )),
      ],
    );
  }

  void _showStatusKasusDialog() {
    final noLaporanCtrl = TextEditingController();
    final keteranganCtrl = TextEditingController();
    String status = 'Dalam Penyelidikan';

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Update Status'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: noLaporanCtrl, decoration: const InputDecoration(labelText: 'No Laporan')),
            DropdownButtonFormField<String>(
              initialValue: status,
              items: ['Dalam Penyelidikan', 'Dalam Penyidikan', 'Selesai', 'Ditutup'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) { if (v != null) status = v; },
            ),
            TextField(controller: keteranganCtrl, decoration: const InputDecoration(labelText: 'Keterangan')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          TextButton(
            onPressed: () {
              _dataService.addStatusKasus(StatusKasus(
                idStatus: _dataService.generateIdStatus(),
                idVerifikasi: '',
                noLaporan: noLaporanCtrl.text,
                status: status,
                tanggalUpdate: DateTime.now(),
                keterangan: keteranganCtrl.text,
              ));
              Navigator.pop(ctx);
              setState(() {});
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }
}

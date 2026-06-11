import 'package:flutter/material.dart';
import '../models/laporan.dart';
import '../models/pemeriksaan.dart';
import '../models/penyelidikan.dart';
import '../models/verifikasi.dart';
import '../models/status_kasus.dart';
import '../services/data_service.dart';

class TrackingScreen extends StatefulWidget {
  const TrackingScreen({super.key});

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  final DataService _dataService = DataService();
  final _searchController = TextEditingController();
  Map<String, dynamic>? _trackingResult;
  bool _hasSearched = false;
  bool _notFound = false;

  void _searchLaporan() {
    final noLaporan = _searchController.text.trim();
    if (noLaporan.isEmpty) return;

    final result = _dataService.trackKasus(noLaporan);

    setState(() {
      _hasSearched = true;
      _trackingResult = result;
      _notFound = result == null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cek Status Laporan'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              labelText: 'Nomor Laporan',
              suffixIcon: IconButton(
                icon: const Icon(Icons.search),
                onPressed: _searchLaporan,
              ),
              border: const OutlineInputBorder(),
            ),
            onSubmitted: (_) => _searchLaporan(),
          ),
          const SizedBox(height: 16),
          if (_hasSearched && _notFound)
            const Center(child: Text('Laporan Tidak Ditemukan')),
          if (_hasSearched && _trackingResult != null)
            _buildTrackingResult(_trackingResult!),
          if (!_hasSearched) ...[
            const SizedBox(height: 32),
            const Text('Recent Laporan',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            if (_dataService.laporanList.isEmpty)
              const Text('Belum ada laporan')
            else
              ..._dataService.laporanList.reversed.take(5).map((l) => Card(
                    child: ListTile(
                      title: Text(l.noLaporan),
                      subtitle: Text(l.jenisKriminal),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        _searchController.text = l.noLaporan;
                        _searchLaporan();
                      },
                    ),
                  )),
          ],
        ],
      ),
    ),
    );
  }

  Widget _buildTrackingResult(Map<String, dynamic> result) {
    final laporan = result['laporan'] as Laporan;
    final status = result['status'] as StatusKasus?;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (status != null)
          Card(
            child: ListTile(
              title: Text('Status: ${status.status}',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(status.keterangan),
            ),
          ),
        const SizedBox(height: 16),
        const Text('Informasi Laporan',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        Text('No. Laporan: ${laporan.noLaporan}'),
        Text('Jenis: ${laporan.jenisKriminal}'),
        Text('Tanggal: ${laporan.tanggalLaporan.toString().split(' ')[0]}'),
        Text('Uraian: ${laporan.uraianKejadian}'),
        const SizedBox(height: 16),
        const Text('Timeline Kasus',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        _buildTimelineList(result),
      ],
    );
  }

  Widget _buildTimelineList(Map<String, dynamic> result) {
    final List<Map<String, dynamic>> timelineItems = [];

    final laporan = result['laporan'] as Laporan;
    timelineItems.add({
      'title': 'Laporan Dibuat',
      'date': laporan.tanggalLaporan,
    });

    final pemeriksaan = result['pemeriksaan'] as Pemeriksaan?;
    if (pemeriksaan != null) {
      timelineItems.add({
        'title': 'Pemeriksaan: ${pemeriksaan.statusLaporan}',
        'date': pemeriksaan.tglPemeriksaan,
      });
    }

    final penyelidikan = result['penyelidikan'] as Penyelidikan?;
    if (penyelidikan != null) {
      timelineItems.add({
        'title': 'Penyelidikan Dimulai',
        'date': penyelidikan.tanggalMulai,
      });
    }

    final verifikasi = result['verifikasi'] as Verifikasi?;
    if (verifikasi != null) {
      timelineItems.add({
        'title': 'Verifikasi Selesai',
        'date': verifikasi.tglVerifikasi,
      });
    }

    final status = result['status'] as StatusKasus?;
    if (status != null) {
      timelineItems.add({
        'title': 'Status: ${status.status}',
        'date': status.tanggalUpdate,
      });
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: timelineItems.length,
      itemBuilder: (context, index) {
        final item = timelineItems[index];
        return ListTile(
          leading: const Icon(Icons.circle, size: 12),
          title: Text(item['title']),
          subtitle: Text(item['date'].toString().split(' ')[0]),
        );
      },
    );
  }
}

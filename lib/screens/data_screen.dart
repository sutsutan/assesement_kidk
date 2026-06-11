import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/data_service.dart';

class DataScreen extends StatelessWidget {
  const DataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dataService = DataService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Master'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
        const Text('Daftar Laporan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        if (dataService.laporanList.isEmpty)
          const Text('Belum ada data')
        else
          ...dataService.laporanList.map((l) {
            final status = dataService.getStatusByLaporan(l.noLaporan);
            return Card(
              child: ListTile(
                title: Text(l.noLaporan),
                subtitle: Text('Jenis: ${l.jenisKriminal}\nStatus: ${status?.status ?? "Menunggu"}'),
                isThreeLine: true,
                trailing: IconButton(
                  icon: const Icon(Icons.copy, size: 20),
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: l.noLaporan));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Nomor laporan disalin')),
                    );
                  },
                ),
              ),
            );
          }),

        const SizedBox(height: 24),
        const Text('Daftar Pelapor', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        if (dataService.pelaporList.isEmpty)
          const Text('Belum ada data')
        else
          ...dataService.pelaporList.map((p) => Card(
            child: ListTile(
              title: Text(p.nama),
              subtitle: Text('KTP: ${p.noKtp}\nTelp: ${p.noTelepon}'),
              isThreeLine: true,
            ),
          )),

        const SizedBox(height: 24),
        const Text('Daftar Penyidik', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        ...dataService.penyidikList.map((p) => Card(
          child: ListTile(
            title: Text(p.nama),
            subtitle: Text('Pangkat: ${p.pangkat}'),
          ),
        )),
      ],
    ),
    );
  }
}

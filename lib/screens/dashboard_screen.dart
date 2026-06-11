import 'package:flutter/material.dart';
import 'laporan_screen.dart';
import 'tracking_screen.dart';
import 'admin_screen.dart';
import 'data_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Beranda'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text(
            'Sistem Pelayanan Pengaduan Masyarakat',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ListTile(
            leading: const Icon(Icons.add),
            title: const Text('Buat Laporan Baru'),
            tileColor: Colors.blue.shade50,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const LaporanScreen()),
              );
            },
          ),
          const SizedBox(height: 8),
          ListTile(
            leading: const Icon(Icons.search),
            title: const Text('Cek Status Laporan'),
            tileColor: Colors.blue.shade50,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TrackingScreen()),
              );
            },
          ),
          const SizedBox(height: 8),
          ListTile(
            leading: const Icon(Icons.admin_panel_settings),
            title: const Text('Panel Admin'),
            tileColor: Colors.blue.shade50,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AdminScreen()),
              );
            },
          ),
          const SizedBox(height: 8),
          ListTile(
            leading: const Icon(Icons.list),
            title: const Text('Data Master'),
            tileColor: Colors.blue.shade50,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const DataScreen()),
              );
            },
          ),
          const SizedBox(height: 32),
          const Text(
            'Alur Pengaduan:',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text('1. Pelapor datang ke kantor polisi\n'
              '2. Petugas piket mencatat data pelapor\n'
              '3. Petugas memberikan nomor laporan\n'
              '4. Laporan diteruskan ke penyidik\n'
              '5. Penyidik melakukan pemeriksaan awal\n'
              '6. Penyelidikan dilakukan jika laporan valid\n'
              '7. Hasil diserahkan ke kepala unit untuk verifikasi\n'
              '8. Status kasus diperbarui\n'),
        ],
      ),
    );
  }
}

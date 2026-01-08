import 'package:flutter/material.dart';
import '../services/data_service.dart';

class RiwayatPage extends StatelessWidget {
  const RiwayatPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dataService = DataService();
    final riwayatTransaksi = dataService.riwayatTransaksi;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Transaksi'),
        elevation: 2,
      ),
      body: riwayatTransaksi.isEmpty
          ? const Center(child: Text('Belum ada riwayat transaksi'))
          : ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: riwayatTransaksi.length,
              itemBuilder: (context, index) {
                final transaksi = riwayatTransaksi[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: transaksi.jenis == 'Masuk' ? Colors.green : Colors.red,
                      child: Icon(
                        transaksi.jenis == 'Masuk' ? Icons.add : Icons.remove,
                        color: Colors.white,
                      ),
                    ),
                    title: Text(
                      transaksi.namaBarang,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${transaksi.jenis} • ${transaksi.jumlah} unit'),
                        if (transaksi.keterangan.isNotEmpty)
                          Text(
                            transaksi.keterangan,
                            style: const TextStyle(fontSize: 12),
                          ),
                      ],
                    ),
                    trailing: Text(
                      '${transaksi.tanggal.day}/${transaksi.tanggal.month}/${transaksi.tanggal.year}\n${transaksi.tanggal.hour}:${transaksi.tanggal.minute.toString().padLeft(2, '0')}',
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                      textAlign: TextAlign.right,
                    ),
                  ),
                );
              },
            ),
    );
  }
}
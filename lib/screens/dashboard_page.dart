import 'package:flutter/material.dart';
import '../services/data_service.dart';
import '../widgets/info_card.dart';

class DashboardPage extends StatelessWidget {
  final VoidCallback onUpdate;

  const DashboardPage({Key? key, required this.onUpdate}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dataService = DataService();
    final daftarBarang = dataService.daftarBarang;
    final riwayatTransaksi = dataService.riwayatTransaksi;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Ringkasan Stok',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: InfoCard(
                    title: 'Total Jenis Barang',
                    value: dataService.getTotalJenisBarang().toString(),
                    icon: Icons.category,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: InfoCard(
                    title: 'Total Stok',
                    value: dataService.getTotalStok().toString(),
                    icon: Icons.inventory_2,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: InfoCard(
                    title: 'Stok Masuk',
                    value: dataService.getTotalStokMasuk().toString(),
                    icon: Icons.arrow_downward,
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: InfoCard(
                    title: 'Stok Keluar',
                    value: dataService.getTotalStokKeluar().toString(),
                    icon: Icons.arrow_upward,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Transaksi Terakhir',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            riwayatTransaksi.isEmpty
                ? const Card(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(child: Text('Belum ada transaksi')),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: riwayatTransaksi.length > 5 ? 5 : riwayatTransaksi.length,
                    itemBuilder: (context, index) {
                      final transaksi = riwayatTransaksi[index];
                      return Card(
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: transaksi.jenis == 'Masuk' ? Colors.green : Colors.red,
                            child: Icon(
                              transaksi.jenis == 'Masuk' ? Icons.add : Icons.remove,
                              color: Colors.white,
                            ),
                          ),
                          title: Text(transaksi.namaBarang),
                          subtitle: Text('${transaksi.jenis} • ${transaksi.jumlah} unit'),
                          trailing: Text(
                            '${transaksi.tanggal.day}/${transaksi.tanggal.month}',
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ),
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../models/barang.dart';
import '../services/data_service.dart';

class StokPage extends StatefulWidget {
  final VoidCallback onUpdate;

  const StokPage({Key? key, required this.onUpdate}) : super(key: key);

  @override
  State<StokPage> createState() => _StokPageState();
}

class _StokPageState extends State<StokPage> {
  final dataService = DataService();

  void _tambahBarang(Barang barang) {
    dataService.tambahBarang(barang);
    setState(() {});
    widget.onUpdate();
  }

  void _editBarang(int index, Barang barang) {
    dataService.editBarang(index, barang);
    setState(() {});
    widget.onUpdate();
  }

  void _hapusBarang(int index) {
    dataService.hapusBarang(index);
    setState(() {});
    widget.onUpdate();
  }

  void _tampilkanFormBarang({Barang? barang, int? index}) {
    final namaController = TextEditingController(text: barang?.nama ?? '');
    final jumlahController = TextEditingController(text: barang?.jumlah.toString() ?? '');
    final satuanController = TextEditingController(text: barang?.satuan ?? '');
    final lokasiController = TextEditingController(text: barang?.lokasi ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(barang == null ? 'Tambah Barang' : 'Edit Barang'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Barang',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: jumlahController,
                decoration: const InputDecoration(
                  labelText: 'Jumlah',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: satuanController,
                decoration: const InputDecoration(
                  labelText: 'Satuan',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: lokasiController,
                decoration: const InputDecoration(
                  labelText: 'Lokasi',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              if (namaController.text.isNotEmpty && jumlahController.text.isNotEmpty) {
                final barangBaru = Barang(
                  id: barang?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
                  nama: namaController.text,
                  jumlah: int.tryParse(jumlahController.text) ?? 0,
                  satuan: satuanController.text,
                  lokasi: lokasiController.text,
                );

                if (index == null) {
                  _tambahBarang(barangBaru);
                } else {
                  _editBarang(index, barangBaru);
                }
                Navigator.pop(context);
              }
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  void _konfirmasiHapus(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: Text('Hapus ${dataService.daftarBarang[index].nama} dari stok?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              _hapusBarang(index);
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final daftarBarang = dataService.daftarBarang;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Stok Barang'),
        elevation: 2,
      ),
      body: daftarBarang.isEmpty
          ? const Center(child: Text('Belum ada data barang'))
          : ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: daftarBarang.length,
              itemBuilder: (context, index) {
                final barang = daftarBarang[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue,
                      child: Text(
                        barang.jumlah.toString(),
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                    title: Text(barang.nama, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${barang.satuan} • ${barang.lokasi}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _tampilkanFormBarang(barang: barang, index: index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _konfirmasiHapus(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _tampilkanFormBarang(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
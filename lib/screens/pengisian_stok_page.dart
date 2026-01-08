import 'package:flutter/material.dart';
import '../models/transaksi.dart';
import '../services/data_service.dart';

class PengisianStokPage extends StatefulWidget {
  final VoidCallback onUpdate;

  const PengisianStokPage({Key? key, required this.onUpdate}) : super(key: key);

  @override
  State<PengisianStokPage> createState() => _PengisianStokPageState();
}

class _PengisianStokPageState extends State<PengisianStokPage> {
  final dataService = DataService();
  String? _selectedBarangId;
  String _jenisTransaksi = 'Masuk';
  final _jumlahController = TextEditingController();
  final _keteranganController = TextEditingController();

  void _prosesTransaksi() {
    if (_selectedBarangId == null || _jumlahController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lengkapi semua data!')),
      );
      return;
    }

    final barang = dataService.getBarangById(_selectedBarangId!);
    if (barang == null) return;

    final jumlah = int.tryParse(_jumlahController.text) ?? 0;

    if (_jenisTransaksi == 'Keluar' && barang.jumlah < jumlah) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Stok tidak mencukupi!')),
      );
      return;
    }

    // Update stok
    dataService.updateStokBarang(_selectedBarangId!, jumlah, _jenisTransaksi);

    // Buat transaksi
    final transaksi = Transaksi(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      barangId: barang.id,
      namaBarang: barang.nama,
      jenis: _jenisTransaksi,
      jumlah: jumlah,
      tanggal: DateTime.now(),
      keterangan: _keteranganController.text,
    );

    dataService.tambahTransaksi(transaksi);

    // Clear form
    _jumlahController.clear();
    _keteranganController.clear();
    setState(() {
      _selectedBarangId = null;
    });

    widget.onUpdate();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Transaksi $_jenisTransaksi berhasil!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final daftarBarang = dataService.daftarBarang;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengisian Stok'),
        elevation: 2,
      ),
      body: daftarBarang.isEmpty
          ? const Center(child: Text('Tambahkan barang terlebih dahulu'))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Jenis Transaksi', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: RadioListTile<String>(
                          title: const Text('Stok Masuk'),
                          value: 'Masuk',
                          groupValue: _jenisTransaksi,
                          onChanged: (value) {
                            setState(() {
                              _jenisTransaksi = value!;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<String>(
                          title: const Text('Stok Keluar'),
                          value: 'Keluar',
                          groupValue: _jenisTransaksi,
                          onChanged: (value) {
                            setState(() {
                              _jenisTransaksi = value!;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text('Pilih Barang', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    initialValue: _selectedBarangId,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Pilih barang',
                    ),
                    items: daftarBarang.map((barang) {
                      return DropdownMenuItem(
                        value: barang.id,
                        child: Text('${barang.nama} (Stok: ${barang.jumlah})'),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedBarangId = value;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  const Text('Jumlah', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _jumlahController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Masukkan jumlah',
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),
                  const Text('Keterangan', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _keteranganController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Keterangan (opsional)',
                    ),
                    maxLines: 3,
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _prosesTransaksi,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _jenisTransaksi == 'Masuk' ? Colors.green : Colors.red,
                      ),
                      child: Text(
                        'Proses $_jenisTransaksi',
                        style: const TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  @override
  void dispose() {
    _jumlahController.dispose();
    _keteranganController.dispose();
    super.dispose();
  }
}
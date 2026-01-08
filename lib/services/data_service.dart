import '../models/barang.dart';
import '../models/transaksi.dart';

class DataService {
  // Singleton pattern
  static final DataService _instance = DataService._internal();
  factory DataService() => _instance;
  DataService._internal();

  // Data storage
  final List<Barang> _daftarBarang = [
    Barang(id: '1', nama: 'Laptop Dell', jumlah: 15, satuan: 'Unit', lokasi: 'Rak A1'),
    Barang(id: '2', nama: 'Mouse Wireless', jumlah: 50, satuan: 'Unit', lokasi: 'Rak B2'),
    Barang(id: '3', nama: 'Keyboard Mechanical', jumlah: 30, satuan: 'Unit', lokasi: 'Rak B1'),
  ];

  final List<Transaksi> _riwayatTransaksi = [];

  // Getters
  List<Barang> get daftarBarang => _daftarBarang;
  List<Transaksi> get riwayatTransaksi => _riwayatTransaksi;

  // CRUD Barang
  void tambahBarang(Barang barang) {
    _daftarBarang.add(barang);
  }

  void editBarang(int index, Barang barang) {
    _daftarBarang[index] = barang;
  }

  void hapusBarang(int index) {
    _daftarBarang.removeAt(index);
  }

  Barang? getBarangById(String id) {
    try {
      return _daftarBarang.firstWhere((b) => b.id == id);
    } catch (e) {
      return null;
    }
  }

  // Transaksi
  void tambahTransaksi(Transaksi transaksi) {
    _riwayatTransaksi.insert(0, transaksi);
  }

  void updateStokBarang(String barangId, int jumlah, String jenis) {
    final barang = getBarangById(barangId);
    if (barang != null) {
      if (jenis == 'Masuk') {
        barang.jumlah += jumlah;
      } else {
        barang.jumlah -= jumlah;
      }
    }
  }

  // Statistics
  int getTotalJenisBarang() => _daftarBarang.length;

  int getTotalStok() => _daftarBarang.fold(0, (sum, item) => sum + item.jumlah);

  int getTotalStokMasuk() =>
      _riwayatTransaksi.where((t) => t.jenis == 'Masuk').fold(0, (sum, t) => sum + t.jumlah);

  int getTotalStokKeluar() =>
      _riwayatTransaksi.where((t) => t.jenis == 'Keluar').fold(0, (sum, t) => sum + t.jumlah);
}
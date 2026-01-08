class Transaksi {
  String id;
  String barangId;
  String namaBarang;
  String jenis; // 'Masuk' atau 'Keluar'
  int jumlah;
  DateTime tanggal;
  String keterangan;

  Transaksi({
    required this.id,
    required this.barangId,
    required this.namaBarang,
    required this.jenis,
    required this.jumlah,
    required this.tanggal,
    required this.keterangan,
  });

  // Convert to Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'barangId': barangId,
      'namaBarang': namaBarang,
      'jenis': jenis,
      'jumlah': jumlah,
      'tanggal': tanggal.toIso8601String(),
      'keterangan': keterangan,
    };
  }

  // Create from Map
  factory Transaksi.fromMap(Map<String, dynamic> map) {
    return Transaksi(
      id: map['id'],
      barangId: map['barangId'],
      namaBarang: map['namaBarang'],
      jenis: map['jenis'],
      jumlah: map['jumlah'],
      tanggal: DateTime.parse(map['tanggal']),
      keterangan: map['keterangan'],
    );
  }
}
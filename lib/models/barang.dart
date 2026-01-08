class Barang {
  String id;
  String nama;
  int jumlah;
  String satuan;
  String lokasi;

  Barang({
    required this.id,
    required this.nama,
    required this.jumlah,
    required this.satuan,
    required this.lokasi,
  });

  // Convert to Map untuk database
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'jumlah': jumlah,
      'satuan': satuan,
      'lokasi': lokasi,
    };
  }

  // Create from Map
  factory Barang.fromMap(Map<String, dynamic> map) {
    return Barang(
      id: map['id'],
      nama: map['nama'],
      jumlah: map['jumlah'],
      satuan: map['satuan'],
      lokasi: map['lokasi'],
    );
  }
}
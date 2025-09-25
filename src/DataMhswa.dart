import 'dart:io';

void main() {
  Map<String, Map<String, String>> mahasiswa = {};

  for (int i = 1; i <= 10; i++) {
    stdout.write("Nama mahasiswa ke-$i : ");
    String? nama = stdin.readLineSync();

    stdout.write("NPM mahasiswa ke-$i : ");
    String? npm = stdin.readLineSync();

    stdout.write("Angkatan mahasiswa ke-$i : ");
    String? angkatan = stdin.readLineSync();

    if (npm != null && nama != null && angkatan != null) {
      mahasiswa[npm] = {
        'nama': nama,
        'angkatan': angkatan,
      };
    }
    print("");
  }

  stdout.write("Masukkan Nama mahasiswa yang ingin dicari: ");
  String? cariNama = stdin.readLineSync();

  bool ditemukan = false;

  if (cariNama != null) {
    mahasiswa.forEach((npm, data) {
      if (data['nama']!.toLowerCase() == cariNama.toLowerCase()) {
        print("\nNama Mahasiswa : ${data['nama']}");
        print("NPM            : $npm");
        print("Angkatan       : ${data['angkatan']}");
        ditemukan = true;
      }
    });

    if (!ditemukan) {
      print("\nData dengan nama '$cariNama' tidak ditemukan.");
    }
  }
}
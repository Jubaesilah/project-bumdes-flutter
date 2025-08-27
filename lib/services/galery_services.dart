import 'dart:convert';
import 'package:http/http.dart' as http;

class LayananGalery {
  final String baseUrl = 'https://praktikum-cpanel-unbin.com/kelompok_ojan/school_apps_api';

  Future<List<dynamic>> ambilSemuaGalery() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/galery.php'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['data'] ?? [];
      } else {
        throw Exception('Gagal mengambil data galeri');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<void> tambahGalery(String judul, String foto, String isi, String tanggal, String status, String kdPetugas) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/galery.php'),
        body: {
          'judul_galery': judul,
          'foto_galery': foto,
          'isi_galery': isi,
          'tgl_post_galery': tanggal,
          'status_galery': status,
          'kd_petugas': kdPetugas,
        },
      );
      if (response.statusCode != 200) {
        throw Exception('Gagal menambah galeri');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<void> perbaruiGalery(String kdGalery, String judul, String foto, String isi, String tanggal, String status, String kdPetugas) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/galery.php'),
        body: {
          'kd_galery': kdGalery,
          'judul_galery': judul,
          'foto_galery': foto,
          'isi_galery': isi,
          'tgl_post_galery': tanggal,
          'status_galery': status,
          'kd_petugas': kdPetugas,
        },
      );
      if (response.statusCode != 200) {
        throw Exception('Gagal memperbarui galeri');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<void> hapusGalery(String kdGalery) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/galery.php'),
        body: {'kd_galery': kdGalery},
      );
      if (response.statusCode != 200) {
        throw Exception('Gagal menghapus galeri');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
} 
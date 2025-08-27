import 'dart:convert';
import 'package:http/http.dart' as http;

class InfoService {
  final String baseUrl = 'https://praktikum-cpanel-unbin.com/kelompok_ojan/school_apps_api';

  Future<List<dynamic>> fetchAllInfo() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/info.php'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['data'] ?? [];
      } else {
        throw Exception('Gagal mengambil data info');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<void> tambahInfo(String judul, String isi, String kdPetugas) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/info.php'),
        body: {
          'judul_info': judul,
          'isi_info': isi,
          'kd_petugas': kdPetugas,
        },
      );
      if (response.statusCode != 200) {
        throw Exception('Gagal menambah info');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<void> perbaruiInfo(String kdInfo, String judul, String isi, String status) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/info.php'),
        body: {
          'kd_info': kdInfo,
          'judul_info': judul,
          'isi_info': isi,
          'status_info': status,
        },
      );
      if (response.statusCode != 200) {
        throw Exception('Gagal memperbarui info');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<void> hapusInfo(String kdInfo) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/info.php'),
        body: {'kd_info': kdInfo},
      );
      if (response.statusCode != 200) {
        throw Exception('Gagal menghapus info');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
} 
import 'dart:convert';
import 'package:http/http.dart' as http;

class LayananAgenda {
  final String baseUrl = 'https://praktikum-cpanel-unbin.com/kelompok_ojan/school_apps_api';

  Future<List<dynamic>> ambilSemuaAgenda() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/agenda.php'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['data'] ?? [];
      } else {
        throw Exception('Gagal mengambil data agenda');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<void> tambahAgenda(String judul, String isi, String tanggal, String kdPetugas) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/agenda.php'),
        body: {
          'judul_agenda': judul,
          'isi_agenda': isi,
          'tgl_agenda': tanggal,
          'kd_petugas': kdPetugas,
        },
      );
      if (response.statusCode != 200) {
        throw Exception('Gagal menambah agenda');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<void> perbaruiAgenda(String kdAgenda, String judul, String isi, String tanggal, String kdPetugas) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/agenda.php'),
        body: {
          'kd_agenda': kdAgenda,
          'judul_agenda': judul,
          'isi_agenda': isi,
          'tgl_agenda': tanggal,
          'kd_petugas': kdPetugas,
        },
      );
      if (response.statusCode != 200) {
        throw Exception('Gagal memperbarui agenda');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<void> hapusAgenda(String kdAgenda) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/agenda.php'),
        body: {'kd_agenda': kdAgenda},
      );
      if (response.statusCode != 200) {
        throw Exception('Gagal menghapus agenda');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
} 
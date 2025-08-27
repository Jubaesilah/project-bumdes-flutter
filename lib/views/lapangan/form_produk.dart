import 'package:flutter/material.dart';

class AppColors {
  static const Color latar = Color(0xFFFFEB3B);
  static const Color teks = Color(0xFF212121);
  static const Color aksen = Color(0xFF4CAF50);
  static const Color putih = Colors.white;
  static const Color kuning = Color(0xFFFFEB3B);
}

class FormProdukPage extends StatefulWidget {
  final Map<String, dynamic>? produk;

  const FormProdukPage({super.key, this.produk});

  @override
  State<FormProdukPage> createState() => _FormProdukPageState();
}

class _FormProdukPageState extends State<FormProdukPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _hargaController = TextEditingController();
  final _stokController = TextEditingController();
  final _deskripsiController = TextEditingController();
  String _selectedKategori = 'Lapangan Rumput Sintetis';

  final List<String> _kategoriList = [
    'Lapangan Rumput Sintetis',
    'Lapangan Rumput Asli',
    'Lapangan Futsal Indoor',
    'Lapangan Futsal Outdoor',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.produk != null) {
      _namaController.text = widget.produk!['nama'];
      _hargaController.text = widget.produk!['harga'].toString();
      _stokController.text = widget.produk!['stok'].toString();
      _deskripsiController.text = widget.produk!['deskripsi'];
      _selectedKategori = widget.produk!['kategori'];
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    _hargaController.dispose();
    _stokController.dispose();
    _deskripsiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.latar,
      appBar: AppBar(
        title: Text(
          widget.produk == null ? 'Tambah Lapangan' : 'Edit Lapangan',
          style: const TextStyle(color: AppColors.teks),
        ),
        backgroundColor: AppColors.kuning,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.teks),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _namaController,
                decoration: InputDecoration(
                  labelText: 'Nama Lapangan',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  filled: true,
                  fillColor: AppColors.putih,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama lapangan harus diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedKategori,
                decoration: InputDecoration(
                  labelText: 'Kategori Lapangan',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  filled: true,
                  fillColor: AppColors.putih,
                ),
                items: _kategoriList.map((String kategori) {
                  return DropdownMenuItem<String>(
                    value: kategori,
                    child: Text(kategori),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedKategori = newValue!;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Kategori harus dipilih';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _hargaController,
                decoration: InputDecoration(
                  labelText: 'Harga per Jam (Rp)',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  filled: true,
                  fillColor: AppColors.putih,
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Harga harus diisi';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Harga harus berupa angka';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _stokController,
                decoration: InputDecoration(
                  labelText: 'Jumlah Lapangan',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  filled: true,
                  fillColor: AppColors.putih,
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Jumlah lapangan harus diisi';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Jumlah lapangan harus berupa angka';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _deskripsiController,
                decoration: InputDecoration(
                  labelText: 'Deskripsi Lapangan',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  filled: true,
                  fillColor: AppColors.putih,
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Deskripsi harus diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.aksen,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  widget.produk == null ? 'Tambah Lapangan' : 'Simpan Perubahan',
                  style: const TextStyle(
                    fontSize: 16,
                    color: AppColors.putih,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final produk = {
        'nama': _namaController.text,
        'kategori': _selectedKategori,
        'harga': int.parse(_hargaController.text),
        'stok': int.parse(_stokController.text),
        'deskripsi': _deskripsiController.text,
      };

      Navigator.pop(context, produk);
    }
  }
}

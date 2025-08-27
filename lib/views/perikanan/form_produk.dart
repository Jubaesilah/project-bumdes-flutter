import 'package:flutter/material.dart';

class AppColors {
  static const Color latar = Color.fromARGB(255, 255, 255, 231); // Kuning muda untuk latar
  static const Color teks = Color(0xFF212121); // Hitam untuk teks
  static const Color aksen = Color(0xFF4CAF50); // Hijau untuk aksen
  static const Color putih = Colors.white;
  static const Color kuning = Color(0xFFFFEB3B); // Kuning untuk highlight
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
  String _selectedKategori = 'Ikan Segar';
  bool _isEdit = false;

  final List<String> _kategoriList = [
    'Ikan Segar',
    'Ikan Asin',
    'Ikan Kering',
    'Ikan Olahan',
    'Bibit Ikan',
    'Pakan Ikan',
    'Alat Perikanan',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.produk != null) {
      _isEdit = true;
      _namaController.text = widget.produk!['nama'] ?? '';
      _hargaController.text = widget.produk!['harga'] ?? '';
      _stokController.text = widget.produk!['stok'] ?? '';
      _deskripsiController.text = widget.produk!['deskripsi'] ?? '';
      _selectedKategori = widget.produk!['kategori'] ?? 'Ikan Segar';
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

  void _simpanProduk() {
    if (_formKey.currentState!.validate()) {
      // Implementasi logika penyimpanan produk
      final produk = {
        'nama': _namaController.text,
        'kategori': _selectedKategori,
        'harga': _hargaController.text,
        'stok': _stokController.text,
        'deskripsi': _deskripsiController.text,
      };

      // Tampilkan snackbar untuk konfirmasi
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_isEdit ? 'Produk berhasil diperbarui' : 'Produk berhasil ditambahkan'),
          backgroundColor: AppColors.aksen,
        ),
      );

      // Kembali ke halaman sebelumnya
      Navigator.pop(context, produk);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.latar,
      appBar: AppBar(
        title: Text(_isEdit ? 'Edit Produk' : 'Tambah Produk', 
          style: const TextStyle(color: AppColors.teks)),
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
              _buildInputField(
                controller: _namaController,
                label: 'Nama Produk',
                icon: Icons.shopping_bag,
                validator: (value) => value!.isEmpty ? 'Nama produk wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              _buildDropdownField(
                value: _selectedKategori,
                label: 'Kategori',
                icon: Icons.category,
                items: _kategoriList,
                onChanged: (value) {
                  setState(() {
                    _selectedKategori = value!;
                  });
                },
              ),
              const SizedBox(height: 16),
              _buildInputField(
                controller: _hargaController,
                label: 'Harga',
                icon: Icons.attach_money,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Harga wajib diisi';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Harga harus berupa angka';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              _buildInputField(
                controller: _stokController,
                label: 'Stok',
                icon: Icons.inventory,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Stok wajib diisi';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Stok harus berupa angka';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              _buildInputField(
                controller: _deskripsiController,
                label: 'Deskripsi',
                icon: Icons.description,
                maxLines: 3,
                validator: (value) => value!.isEmpty ? 'Deskripsi wajib diisi' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _simpanProduk,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.aksen,
                  foregroundColor: AppColors.putih,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  _isEdit ? 'Simpan Perubahan' : 'Tambah Produk',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    int? maxLines,
    required String? Function(String?) validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: AppColors.teks),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        filled: true,
        fillColor: AppColors.putih,
      ),
      keyboardType: keyboardType,
      maxLines: maxLines ?? 1,
      validator: validator,
    );
  }

  Widget _buildDropdownField({
    required String value,
    required String label,
    required IconData icon,
    required List<String> items,
    required void Function(String?) onChanged,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: AppColors.teks),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        filled: true,
        fillColor: AppColors.putih,
      ),
      items: items.map((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
      onChanged: onChanged,
      validator: (value) => value == null ? 'Kategori wajib dipilih' : null,
    );
  }
}

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'profil_page.dart';

class EditProfilPage extends StatefulWidget {
  final VoidCallback onSave;
  const EditProfilPage({super.key, required this.onSave});

  @override
  State<EditProfilPage> createState() => _EditProfilPageState();
}

class _EditProfilPageState extends State<EditProfilPage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _namaController;
  late TextEditingController _tentangController;
  late TextEditingController _pendidikanController;
  late TextEditingController _lokasiController;
  late TextEditingController _kontakController;
  late TextEditingController _skillsController;

  String? _selectedImagePath;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(text: ProfilData.nama);
    _tentangController = TextEditingController(text: ProfilData.tentang);
    _pendidikanController =
        TextEditingController(text: ProfilData.pendidikan);
    _lokasiController = TextEditingController(text: ProfilData.lokasi);
    _kontakController = TextEditingController(text: ProfilData.kontak);
    _skillsController =
        TextEditingController(text: ProfilData.skills.join(', '));
    _selectedImagePath = ProfilData.fotoPath;
  }

  @override
  void dispose() {
    _namaController.dispose();
    _tentangController.dispose();
    _pendidikanController.dispose();
    _lokasiController.dispose();
    _kontakController.dispose();
    _skillsController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final XFile? picked =
    await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _selectedImagePath = picked.path;
      });
    }
  }

  void _simpanPerubahan() {
    if (_formKey.currentState!.validate()) {
      ProfilData.nama = _namaController.text.trim();
      ProfilData.tentang = _tentangController.text.trim();
      ProfilData.pendidikan = _pendidikanController.text.trim();
      ProfilData.lokasi = _lokasiController.text.trim();
      ProfilData.kontak = _kontakController.text.trim();
      ProfilData.skills = _skillsController.text
          .split(',')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList();
      ProfilData.fotoPath = _selectedImagePath;

      widget.onSave();
      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profil berhasil disimpan!'),
          backgroundColor: Color(0xFF5C6BC0),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profil'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0.5,
        actions: [
          TextButton.icon(
            onPressed: _simpanPerubahan,
            icon: const Icon(Icons.check,
                color: Color(0xFF5C6BC0), size: 18),
            label: const Text('Simpan',
                style: TextStyle(color: Color(0xFF5C6BC0))),
          ),
        ],
      ),
      backgroundColor: const Color(0xFFF4F4FB),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---- Foto Profil ----
              Center(
                child: Column(
                  children: [
                    const Text('Foto Profil',
                        style: TextStyle(
                            color: Color(0xFF5C6BC0),
                            fontWeight: FontWeight.w600,
                            fontSize: 14)),
                    const SizedBox(height: 12),
                    Stack(
                      children: [
                        CircleAvatar(
                          radius: 48,
                          backgroundColor: Colors.grey.shade300,
                          backgroundImage: _selectedImagePath != null
                              ? FileImage(File(_selectedImagePath!))
                              : null,
                          child: _selectedImagePath == null
                              ? const Icon(Icons.person,
                              size: 48, color: Colors.white)
                              : null,
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: GestureDetector(
                            onTap: _pickImage,
                            child: Container(
                              decoration: const BoxDecoration(
                                color: Color(0xFF5C6BC0),
                                shape: BoxShape.circle,
                              ),
                              padding: const EdgeInsets.all(6),
                              child: const Icon(Icons.camera_alt,
                                  size: 16, color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    TextButton.icon(
                      onPressed: _pickImage,
                      icon: const Icon(Icons.photo_library_outlined,
                          size: 16, color: Color(0xFF5C6BC0)),
                      label: const Text('Ganti Foto dari Galeri',
                          style: TextStyle(
                              color: Color(0xFF5C6BC0), fontSize: 13)),
                    ),
                  ],
                ),
              ),

              const Divider(height: 28),

              // ---- Informasi Profil ----
              const Text('Informasi Profil',
                  style: TextStyle(
                      color: Color(0xFF5C6BC0),
                      fontWeight: FontWeight.w600,
                      fontSize: 14)),
              const SizedBox(height: 12),

              // Nama
              _buildTextField(
                controller: _namaController,
                label: 'Nama Lengkap *',
                prefixIcon: Icons.person_outline,
                validator: (v) =>
                v == null || v.isEmpty ? 'Nama tidak boleh kosong' : null,
              ),
              const SizedBox(height: 12),

              // Tentang / Bio
              _buildTextField(
                controller: _tentangController,
                label: 'Bio / Tentang',
                prefixIcon: Icons.info_outline,
                maxLines: 3,
              ),
              const SizedBox(height: 12),

              // Pendidikan
              _buildTextField(
                controller: _pendidikanController,
                label: 'Pendidikan',
                prefixIcon: Icons.school_outlined,
              ),
              const SizedBox(height: 12),

              // Lokasi
              _buildTextField(
                controller: _lokasiController,
                label: 'Lokasi',
                prefixIcon: Icons.location_on_outlined,
              ),
              const SizedBox(height: 12),

              // Kontak
              _buildTextField(
                controller: _kontakController,
                label: 'Kontak (Email)',
                prefixIcon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 12),

              // Skills
              _buildTextField(
                controller: _skillsController,
                label: 'Skills (pisahkan dengan koma)',
                prefixIcon: Icons.star_outline,
                helperText: 'Contoh: Flutter, Dart, Java',
              ),
              const SizedBox(height: 24),

              // Tombol Simpan
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _simpanPerubahan,
                  icon: const Icon(Icons.save_outlined, size: 18),
                  label: const Text('Simpan Perubahan'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5C6BC0),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData prefixIcon,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
    String? helperText,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        helperText: helperText,
        prefixIcon: Icon(prefixIcon, color: const Color(0xFF5C6BC0)),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFF5C6BC0), width: 2),
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      ),
    );
  }
}
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../main.dart';

class EditProfilePage extends StatefulWidget {
  final ProfileData initial;
  const EditProfilePage({super.key, required this.initial});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController _namaCtrl;
  late TextEditingController _tentangCtrl;
  late TextEditingController _pendidikanCtrl;
  late TextEditingController _lokasiCtrl;
  late TextEditingController _kontakCtrl;
  late TextEditingController _skillsCtrl;

  String? _fotoPath;
  final _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _namaCtrl = TextEditingController(text: widget.initial.nama);
    _tentangCtrl = TextEditingController(text: widget.initial.tentang);
    _pendidikanCtrl = TextEditingController(text: widget.initial.pendidikan);
    _lokasiCtrl = TextEditingController(text: widget.initial.lokasi);
    _kontakCtrl = TextEditingController(text: widget.initial.kontak);
    _skillsCtrl = TextEditingController(
        text: widget.initial.skills.join(', '));
    _fotoPath = widget.initial.fotoPath;
  }

  @override
  void dispose() {
    _namaCtrl.dispose();
    _tentangCtrl.dispose();
    _pendidikanCtrl.dispose();
    _lokasiCtrl.dispose();
    _kontakCtrl.dispose();
    _skillsCtrl.dispose();
    super.dispose();
  }

  Future<void> _pilihFoto() async {
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (picked != null) {
      setState(() => _fotoPath = picked.path);
    }
  }

  void _simpan() {
    if (_namaCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama tidak boleh kosong!')),
      );
      return;
    }

    final skillsList = _skillsCtrl.text
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();

    final hasil = widget.initial.copyWith(
      nama: _namaCtrl.text.trim(),
      fotoPath: _fotoPath,
      tentang: _tentangCtrl.text.trim(),
      pendidikan: _pendidikanCtrl.text.trim(),
      lokasi: _lokasiCtrl.text.trim(),
      kontak: _kontakCtrl.text.trim(),
      skills: skillsList.isEmpty ? widget.initial.skills : skillsList,
    );

    Navigator.pop(context, hasil);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profil'),
        actions: [
          TextButton.icon(
            onPressed: _simpan,
            icon: const Icon(Icons.check),
            label: const Text('Simpan'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ===== FOTO PROFIL =====
            Center(
              child: Column(
                children: [
                  Text(
                    'Foto Profil',
                    style: TextStyle(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.indigo.shade100,
                        backgroundImage: _fotoPath != null
                            ? FileImage(File(_fotoPath!))
                            : null,
                        child: _fotoPath == null
                            ? const Icon(Icons.person,
                            size: 60, color: Colors.white)
                            : null,
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: _pilihFoto,
                          child: CircleAvatar(
                            radius: 16,
                            backgroundColor: colorScheme.primary,
                            child: const Icon(Icons.camera_alt,
                                size: 16, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  TextButton.icon(
                    onPressed: _pilihFoto,
                    icon: const Icon(Icons.photo_library, size: 16),
                    label: const Text('Ganti Foto dari Galeri'),
                  ),
                ],
              ),
            ),

            const Divider(height: 32),

            // ===== INFORMASI PROFIL =====
            Text(
              'Informasi Profil',
              style: TextStyle(
                color: colorScheme.primary,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: _namaCtrl,
              decoration: const InputDecoration(
                labelText: 'Nama Lengkap *',
                prefixIcon: Icon(Icons.person_outline),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: _tentangCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Bio / Tentang',
                prefixIcon: Icon(Icons.info_outline),
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: _pendidikanCtrl,
              decoration: const InputDecoration(
                labelText: 'Pendidikan',
                prefixIcon: Icon(Icons.school_outlined),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: _lokasiCtrl,
              decoration: const InputDecoration(
                labelText: 'Lokasi',
                prefixIcon: Icon(Icons.location_on_outlined),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: _kontakCtrl,
              decoration: const InputDecoration(
                labelText: 'Kontak (Email / No. HP)',
                prefixIcon: Icon(Icons.email_outlined),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: _skillsCtrl,
              decoration: const InputDecoration(
                labelText: 'Skills (pisahkan dengan koma)',
                prefixIcon: Icon(Icons.star_outline),
                border: OutlineInputBorder(),
                hintText: 'Flutter, Dart, Java',
              ),
            ),

            const SizedBox(height: 24),

            // ===== TOMBOL SIMPAN =====
            FilledButton.icon(
              onPressed: _simpan,
              icon: const Icon(Icons.save),
              label: const Text('Simpan Perubahan'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
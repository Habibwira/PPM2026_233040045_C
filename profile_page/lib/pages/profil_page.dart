import 'dart:io';
import 'package:flutter/material.dart';
import 'edit_profil_page.dart';
import 'edit_pengalaman_page.dart';

// ========================
// MODEL DATA
// ========================
class ProfilData {
  static String nama = 'Rifs Ramadhani';
  static String tentang = 'Belajar Flutter!';
  static String pendidikan = 'Teknik Informatika - Semester 8';
  static String lokasi = 'Bandung, Jawa Barat';
  static String kontak = 'rifs@student.ac.id';
  static List<String> skills = ['Flutter', 'Dart', 'Java', 'Python', 'Git'];
  static String? fotoPath; // null = pakai asset/avatar default

  static List<PengalamanItem> pengalaman = [];
}

class PengalamanItem {
  String judul;
  String deskripsi;
  String? imagePath;

  PengalamanItem({
    required this.judul,
    required this.deskripsi,
    this.imagePath,
  });
}

// ========================
// HALAMAN PROFIL UTAMA
// ========================
class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  void _refresh() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Saya'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0.5,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      drawer: _buildDrawer(context),
      backgroundColor: const Color(0xFFF4F4FB),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- Header Profil ---
            _buildHeaderProfil(),

            // --- Stats ---
            _buildStats(),

            const SizedBox(height: 12),

            // --- Section Tentang ---
            _buildSectionItem(
              icon: Icons.info_outline,
              iconColor: Colors.blue,
              title: 'Tentang',
              subtitle: ProfilData.tentang,
            ),

            // --- Section Pendidikan ---
            _buildSectionItem(
              icon: Icons.school_outlined,
              iconColor: Colors.teal,
              title: 'Pendidikan',
              subtitle: ProfilData.pendidikan,
            ),

            // --- Section Lokasi ---
            _buildSectionItem(
              icon: Icons.location_on_outlined,
              iconColor: Colors.red,
              title: 'Lokasi',
              subtitle: ProfilData.lokasi,
            ),

            // --- Section Kontak ---
            _buildSectionItem(
              icon: Icons.email_outlined,
              iconColor: Colors.purple,
              title: 'Kontak',
              subtitle: ProfilData.kontak,
            ),

            // --- Section Skills ---
            _buildSkillsSection(),

            // --- Section Pengalaman (BONUS) ---
            _buildPengalamanSection(),

            const SizedBox(height: 16),

            // --- Tombol Edit Profil ---
            Padding(
              padding: const EdgeInsets.only(right: 16, bottom: 24),
              child: Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EditProfilPage(onSave: _refresh),
                      ),
                    );
                    _refresh();
                  },
                  icon: const Icon(Icons.edit, size: 14),
                  label: const Text('Edit Profil'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF5C6BC0),
                    elevation: 2,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---- DRAWER ----
  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFF5C6BC0)),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Text(
                'Menu Utama',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.person_outline),
            title: const Text('Profil'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.grid_view_outlined),
            title: const Text('Widget Gallery'),
            onTap: () => Navigator.pop(context),
          ),
          // BONUS: Navigasi ke halaman upload pengalaman
          ListTile(
            leading: const Icon(Icons.upload_file_outlined),
            title: const Text('Upload Pengalaman'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EditPengalamanPage(onSave: _refresh),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings_outlined),
            title: const Text('Pengaturan'),
            onTap: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  // ---- HEADER FOTO + NAMA ----
  Widget _buildHeaderProfil() {
    return Container(
      color: Colors.white,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: Colors.grey.shade300,
            backgroundImage: ProfilData.fotoPath != null
                ? FileImage(File(ProfilData.fotoPath!))
                : null,
            child: ProfilData.fotoPath == null
                ? const Icon(Icons.person, size: 40, color: Colors.white)
                : null,
          ),
          const SizedBox(height: 10),
          Text(
            ProfilData.nama,
            style: const TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            ProfilData.pendidikan,
            style: const TextStyle(fontSize: 13, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  // ---- STATS ----
  Widget _buildStats() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _statItem('12', 'Post'),
          _statItem('128', 'Teman'),
          _statItem('1.2K', 'Like'),
        ],
      ),
    );
  }

  Widget _statItem(String value, String label) {
    return Column(
      children: [
        Text(value,
            style: const TextStyle(
                fontWeight: FontWeight.bold, fontSize: 16)),
        Text(label,
            style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  // ---- SECTION ITEM GENERIK ----
  Widget _buildSectionItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 1),
      color: Colors.white,
      child: ListTile(
        leading: Icon(icon, color: iconColor),
        title: Text(title,
            style: const TextStyle(
                fontWeight: FontWeight.w600, fontSize: 14)),
        subtitle: Text(subtitle,
            style: const TextStyle(fontSize: 13, color: Colors.grey)),
      ),
    );
  }

  // ---- SECTION SKILLS ----
  Widget _buildSkillsSection() {
    return Container(
      margin: const EdgeInsets.only(bottom: 1),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                Icon(Icons.star_outline, color: Colors.amber, size: 20),
                SizedBox(width: 8),
                Text('Skills',
                    style: TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 14)),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: ProfilData.skills
                  .map((s) => Chip(
                label: Text(s,
                    style: const TextStyle(fontSize: 12)),
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: const BorderSide(color: Colors.grey),
                ),
                padding: const EdgeInsets.symmetric(
                    horizontal: 4, vertical: 0),
                materialTapTargetSize:
                MaterialTapTargetSize.shrinkWrap,
              ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  // ---- SECTION PENGALAMAN (BONUS) ----
  Widget _buildPengalamanSection() {
    return Container(
      margin: const EdgeInsets.only(bottom: 1),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: const [
                    Icon(Icons.collections_bookmark_outlined,
                        color: Colors.indigo, size: 20),
                    SizedBox(width: 8),
                    Text('Pengalaman',
                        style: TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 14)),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFF5C6BC0),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${ProfilData.pengalaman.length}',
                    style: const TextStyle(
                        color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (ProfilData.pengalaman.isEmpty)
              const Text('Belum ada pengalaman.',
                  style: TextStyle(color: Colors.grey, fontSize: 13)),
            ...ProfilData.pengalaman.map((p) => _pengalamanCard(p)),
          ],
        ),
      ),
    );
  }

  Widget _pengalamanCard(PengalamanItem item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: item.imagePath != null
                ? Image.file(
              File(item.imagePath!),
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            )
                : Container(
              width: 60,
              height: 60,
              color: Colors.grey.shade200,
              child: const Icon(Icons.image_outlined,
                  color: Colors.grey),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.judul,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 14)),
                const SizedBox(height: 4),
                Text(item.deskripsi,
                    style: const TextStyle(
                        fontSize: 12, color: Colors.grey),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
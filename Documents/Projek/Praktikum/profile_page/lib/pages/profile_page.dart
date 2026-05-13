import 'package:flutter/material.dart';

import '../widgets/section_card.dart';
import '../widgets/stat_box.dart';
import 'gallery_home.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ================= APP BAR =================
      appBar: AppBar(
        title: const Text('Profil Saya'),
        backgroundColor: const Color(0xFF90CAF9),
      ),

      // ================= DRAWER =================
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Color(0xFF90CAF9),
              ),
              child: Text(
                'Menu',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),

            const ListTile(
              leading: Icon(Icons.home),
              title: Text('Beranda'),
            ),

            const ListTile(
              leading: Icon(Icons.person),
              title: Text('Profil'),
            ),

            // ================= WIDGET GALLERY =================
            ListTile(
              leading: const Icon(Icons.widgets),
              title: const Text('Widget Gallery'),

              onTap: () {
                Navigator.pop(context);

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                    const GalleryHome(),
                  ),
                );
              },
            ),

            // ================= PENGATURAN =================
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Pengaturan'),

              onTap: () {
                showDialog(
                  context: context,

                  builder: (_) => AlertDialog(
                    title:
                    const Text('Pengaturan'),

                    content: const Text(
                      'Halaman pengaturan belum tersedia',
                    ),

                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },

                        child: const Text('OK'),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),

      // ================= BODY =================
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.stretch,

            children: [
              // ================= FOTO PROFIL =================
              Center(
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 50,

                      backgroundImage:
                      NetworkImage(
                        'https://i.pravatar.cc/300',
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Habib Wira',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      'Mahasiswa Teknik Informatika',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors
                            .grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // ================= STATISTIK =================
              const Row(
                children: [
                  Expanded(
                    child: StatBox(
                      label: 'Post',
                      value: '12',
                    ),
                  ),

                  Expanded(
                    child: StatBox(
                      label: 'Teman',
                      value: '128',
                    ),
                  ),

                  Expanded(
                    child: StatBox(
                      label: 'Like',
                      value: '1.2K',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // ================= SECTION =================
              const SectionCard(
                icon: Icons.info_outline,
                title: 'Tentang Saya',
                content:
                'Saya suka belajar Flutter dan pengembangan aplikasi mobile.',
              ),

              const SectionCard(
                icon: Icons.school,
                title: 'Pendidikan',
                content:
                'Universitas Pasundan\nTeknik Informatika',
              ),

              const SectionCard(
                icon: Icons.favorite,
                title: 'Hobi & Minat',
                content:
                'Coding • Film • Musik • Game',
              ),

              const SectionCard(
                icon: Icons.email,
                title: 'Kontak',
                content:
                'habibwira@example.com\n08123456789',
              ),

              // ================= SKILLS =================
              Card(
                margin:
                const EdgeInsets.only(
                  bottom: 12,
                ),

                child: Padding(
                  padding:
                  const EdgeInsets.all(16),

                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.star,
                            color: Colors.blue,
                          ),

                          SizedBox(width: 10),

                          Text(
                            'Skills',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      Wrap(
                        spacing: 8,
                        runSpacing: 8,

                        children: const [
                          Chip(
                            label:
                            Text('Flutter'),
                          ),

                          Chip(
                            label:
                            Text('Dart'),
                          ),

                          Chip(
                            label:
                            Text('Java'),
                          ),

                          Chip(
                            label:
                            Text('MySQL'),
                          ),

                          Chip(
                            label: Text(
                                'UI Design'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // ================= SPASI =================
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),

      // ================= FAB =================
      floatingActionButton:
      FloatingActionButton(
        backgroundColor:
        const Color(0xFF90CAF9),

        onPressed: () {
          ScaffoldMessenger.of(context)
              .showSnackBar(
            const SnackBar(
              content: Text(
                'Edit profil belum tersedia',
              ),
            ),
          );
        },

        child: const Icon(Icons.edit),
      ),

      // ================= BOTTOM NAV =================
      bottomNavigationBar:
      BottomNavigationBar(
        currentIndex: 1,

        type:
        BottomNavigationBarType.fixed,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.message),
            label: 'Pesan',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Setting',
          ),
        ],

        onTap: (i) {},
      ),
    );
  }
}
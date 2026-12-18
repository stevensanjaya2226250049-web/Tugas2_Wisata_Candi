import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wisata_candi/data/candi_data.dart';
import 'package:wisata_candi/widgets/profile_info_item.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // TODO: 1. Deklarasikan variabel yang dibutuhkan
  bool isSignedIn = false;
  String fullName = '';
  String userName = '';
  int favoriteCandiCount = 0;

  // ===== TUGAS: variabel gambar profil (serupa aplikasi contoh take_picture) =====
  String _imageFile = '';
  final picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  /// Membaca data profil dan path gambar profil dari SharedPreferences.
  Future<void> _loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final imagePath = prefs.getString('profile_image_path') ?? '';
    if (!mounted) return;

    setState(() {
      isSignedIn = prefs.getBool('isSignedIn') ?? false;
      fullName = isSignedIn ? (prefs.getString('fullName') ?? '') : '';
      userName = isSignedIn ? (prefs.getString('username') ?? '') : '';
      favoriteCandiCount = candiList.where((candi) => candi.isFavorite).length;
      _imageFile =
          imagePath.isNotEmpty && File(imagePath).existsSync() ? imagePath : '';
    });
  }

  // ===== TUGAS: mengambil gambar dari kamera / galeri =====
  Future<void> _getImage(ImageSource source) async {
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      // Simpan path gambar dengan nama profile_image_path ke SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('profile_image_path', pickedFile.path);
      if (!mounted) return;

      setState(() {
        _imageFile = pickedFile.path;
      });
    }
  }

  // ===== TUGAS: Modal Bottom Sheet pilihan sumber gambar =====
  void _showPicker() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ListTile(
              title: Text(
                'Image Source',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Gallery'),
              onTap: () {
                Navigator.of(context).pop();
                _getImage(ImageSource.gallery);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera),
              title: const Text('Camera'),
              onTap: () {
                Navigator.of(context).pop();
                _getImage(ImageSource.camera);
              },
            ),
          ],
        );
      },
    );
  }

  // TODO: 5. Implementasi fungsi signIn
  Future<void> signIn() async {
    await Navigator.pushNamed(context, '/signin');
    _loadProfile();
  }

  // TODO: 6. Implementasi fungsi signOut
  Future<void> signOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isSignedIn', false);
    _loadProfile();
  }

  /// Mengubah nama lengkap melalui dialog.
  Future<void> _editFullName() async {
    final controller = TextEditingController(text: fullName);
    final newName = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ubah Nama'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'Nama Lengkap'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );

    if (newName != null && newName.isNotEmpty) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('fullName', newName);
      if (!mounted) return;
      setState(() => fullName = newName);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Container(
              height: 200,
              width: double.infinity,
              color: Colors.deepPurple,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  // TODO: 2. Buat bagian ProfileHeader yang berisi gambar profil
                  Align(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 200 - 50),
                      child: Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.deepPurple,
                                width: 2,
                              ),
                              shape: BoxShape.circle,
                            ),
                            // TUGAS: tampilkan gambar dari kamera/galeri
                            child: CircleAvatar(
                              radius: 50,
                              backgroundImage: _imageFile.isNotEmpty
                                  ? FileImage(File(_imageFile))
                                  : const AssetImage(
                                      'images/placeholder_image.png',
                                    ) as ImageProvider,
                            ),
                          ),
                          if (isSignedIn)
                            IconButton(
                              // TUGAS: onPressed IconButton kamera memicu pemilih gambar
                              onPressed: _showPicker,
                              icon: Icon(
                                Icons.camera_alt,
                                color: Colors.deepPurple[50],
                              ),
                              style: IconButton.styleFrom(
                                backgroundColor: Colors.deepPurple,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),

                  // TODO: 3. Buat bagian ProfileInfo yang berisi info profil
                  const SizedBox(height: 20),
                  Divider(color: Colors.deepPurple[100]),
                  const SizedBox(height: 4),
                  ProfileInfoItem(
                    icon: Icons.lock,
                    label: 'Pengguna',
                    value: userName,
                    iconColor: Colors.amber,
                  ),
                  const SizedBox(height: 4),
                  Divider(color: Colors.deepPurple[100]),
                  const SizedBox(height: 4),
                  ProfileInfoItem(
                    icon: Icons.person,
                    label: 'Nama',
                    value: fullName,
                    showEditIcon: isSignedIn,
                    onEditPressed: _editFullName,
                    iconColor: Colors.blue,
                  ),
                  const SizedBox(height: 4),
                  Divider(color: Colors.deepPurple[100]),
                  const SizedBox(height: 4),
                  ProfileInfoItem(
                    icon: Icons.favorite,
                    label: 'Favorit',
                    value: favoriteCandiCount > 0 ? '$favoriteCandiCount' : '',
                    iconColor: Colors.red,
                  ),

                  // TODO: 4. Buat ProfileActions yang berisi TextButton sign in/out
                  const SizedBox(height: 4),
                  Divider(color: Colors.deepPurple[100]),
                  const SizedBox(height: 20),
                  isSignedIn
                      ? TextButton(
                          onPressed: signOut,
                          child: const Text('Sign Out'),
                        )
                      : TextButton(
                          onPressed: signIn,
                          child: const Text('Sign In'),
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

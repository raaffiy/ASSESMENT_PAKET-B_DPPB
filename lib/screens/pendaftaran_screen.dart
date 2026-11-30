import 'package:flutter/material.dart';
import 'package:smarthealth/screens/beranda_screen.dart';

import 'profile_screen.dart';

/// Halaman utama aplikasi SmartHealth yang memuat navigasi Beranda, Pendaftaran,
/// dan Profil, form pendaftaran pasien, SnackBar, AlertDialog, dan BottomAppBar.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const Color _primaryGreen = Color(0xFF1B7A37);

  int _currentIndex = 0;

  // nama pasien, usia, nomor telepon, alamat, keluhan kesehatan
  final TextEditingController _namaPasien = TextEditingController();
  final TextEditingController _usiaPasien = TextEditingController();
  final TextEditingController _nomorTelepon = TextEditingController();
  final TextEditingController _alamatPasien = TextEditingController();
  final TextEditingController _keluhanKesehatan = TextEditingController();

  @override
  void dispose() {
    _namaPasien.dispose();
    _usiaPasien.dispose();
    _nomorTelepon.dispose();
    _alamatPasien.dispose();
    _keluhanKesehatan.dispose();
    super.dispose();
  }

  bool _dataKosong() {
    if (_namaPasien.text.trim().isEmpty ||
        _usiaPasien.text.trim().isEmpty ||
        _nomorTelepon.text.trim().isEmpty ||
        _alamatPasien.text.trim().isEmpty ||
        _keluhanKesehatan.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Seluruh data pasien wajib diisi.'),
          duration: Duration(seconds: 3),
          backgroundColor: Colors.red,
        ),
      );
      return true;
    }
    return false;
  }

  void _kirimLaporan() {
    if (_dataKosong()) return;

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pendaftaran pasien berhasil dikirim'),
        duration: Duration(seconds: 3),
        backgroundColor: _primaryGreen,
      ),
    );
  }

  void _konfirmasiReset() {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          icon: const Icon(
            Icons.warning_amber_rounded,
            color: Colors.orange,
            size: 40,
          ),
          title: const Text('Konfirmasi Reset'),
          content: const Text('Apakah Anda yakin ingin mengosongkan form?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('BATAL'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                _namaPasien.clear();
                _usiaPasien.clear();
                _nomorTelepon.clear();
                _alamatPasien.clear();
                _keluhanKesehatan.clear();
                Navigator.pop(dialogContext);
              },
              child: const Text('RESET'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildInputField({
    required String label,
    required String hintText,
    required TextEditingController controller,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hintText,
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: _primaryGreen, width: 1.8),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLaporanPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF7EE),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFA5D6B3)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: _primaryGreen,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.assignment_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Pendaftaran Pasien',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: _primaryGreen,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Silahkan lengkapi data pemeriksaan anda.',
                          style: TextStyle(fontSize: 13, color: Colors.black87),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: _buildInputField(
                    label: 'Nama Pasien',
                    hintText: 'Masukkan nama pasien',
                    controller: _namaPasien,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildInputField(
                    label: 'Usia',
                    hintText: 'Masukkan usia pasien',
                    controller: _usiaPasien,
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildInputField(
              label: 'Nomor Telepon',
              hintText: 'Masukkan nomor telepon pasien',
              controller: _nomorTelepon,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 16),
            _buildInputField(
              label: 'Alamat',
              hintText: 'Masukkan alamat pasien',
              controller: _alamatPasien,
            ),
            const SizedBox(height: 16),
            _buildInputField(
              label: 'Keluhan Kesehatan',
              hintText: 'Masukkan keluhan kesehatan pasien',
              controller: _keluhanKesehatan,
              maxLines: 3,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: _primaryGreen,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text('SmartHealth'),
      ),
      body: _currentIndex == 0
          ? const BerandaScreen()
          : _currentIndex == 1
          ? _buildLaporanPage()
          : const ProfileScreen(),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_currentIndex == 1)
            MediaQuery.removePadding(
              context: context,
              removeBottom: true,
              child: BottomAppBar(
                color: Colors.white,
                elevation: 4,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _primaryGreen,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 12,
                          ),
                        ),
                        onPressed: _kirimLaporan,
                        icon: const Icon(Icons.send, size: 18),
                        label: const Text('Daftar'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red,
                          side: const BorderSide(color: Colors.red),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 12,
                          ),
                        ),
                        onPressed: _konfirmasiReset,
                        icon: const Icon(Icons.delete_outline, size: 18),
                        label: const Text('Batalkan'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          BottomNavigationBar(
            currentIndex: _currentIndex,
            selectedItemColor: _primaryGreen,
            onTap: (int index) {
              setState(() {
                _currentIndex = index;
              });
            },
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_rounded),
                label: 'Beranda',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.assignment_rounded),
                label: 'Pendaftaran',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline_rounded),
                label: 'Profil',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

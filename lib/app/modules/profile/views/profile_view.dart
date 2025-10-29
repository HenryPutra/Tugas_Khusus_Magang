import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Definisikan warna-warna utama
    const Color primaryColor = Color(0xFF4A43EC);
    const Color lightGreyBg = Color(0xFFF4F6F9);
    const Color redColor = Color(0xFFD91F11); // Warna merah untuk logout

    return Scaffold(
      backgroundColor: lightGreyBg,
      // 1. APP BAR
      appBar: _buildAppBar(primaryColor),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 2. HEADER PROFIL
            _buildHeader(primaryColor),

            // 3. MENU UTAMA
            _buildMenuList(),

            // 4. TOMBOL LOGOUT
            _buildLogoutCard(redColor),

            // 5. FOOTER
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  // WIDGET UNTUK APP BAR
  AppBar _buildAppBar(Color primaryColor) {
    return AppBar(
      backgroundColor: primaryColor,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.close, color: Colors.white),
        onPressed: () => Get.back(),
      ),
      title: const Text(
        'Profile',
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
      centerTitle: true, // <-- DIPERBAIKI: Menengahkan judul
    );
  }

  // WIDGET UNTUK HEADER (AVATAR & INFO)
  Widget _buildHeader(Color primaryColor) {
    // <-- DIPERBAIKI: Hapus Container biru yang membungkus Column
    return Padding(
      padding: const EdgeInsets.only(
        top: 24,
        bottom: 16,
      ), // Beri jarak dari AppBar
      child: Column(
        children: [
          _buildAvatar(primaryColor),
          const SizedBox(height: 16),
          const Text(
            "Henry Putra",
            style: TextStyle(
              // <-- DIPERBAIKI: Ubah warna teks menjadi hitam
              color: Colors.black,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "Toko Fashion Vye",
            style: TextStyle(
              // <-- DIPERBAIKI: Ubah warna teks menjadi abu-abu
              color: Colors.grey[700],
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "Member sejak Januari 2024",
            style: TextStyle(
              // <-- DIPERBAIKI: Ubah warna teks menjadi abu-abu
              color: Colors.grey[700],
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  // WIDGET UNTUK FOTO PROFIL (AVATAR)
  Widget _buildAvatar(Color primaryColor) {
    return Stack(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundColor: const Color(0xFFE0E7FF), // Latar belakang avatar
          child: Icon(Icons.person, size: 60, color: primaryColor),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: CircleAvatar(
            radius: 16,
            backgroundColor: primaryColor, // Latar belakang tombol kamera
            child: const Icon(Icons.camera_alt, size: 18, color: Colors.white),
          ),
        ),
      ],
    );
  }

  // WIDGET UNTUK DAFTAR MENU
  Widget _buildMenuList() {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey[200]!),
      ),
      elevation: 0,
      semanticContainer: false,
      clipBehavior: Clip.antiAlias,
      child: Column(
        // <-- HANYA GUNAKAN SATU CHILD INI
        children: [
          _buildMenuItem(
            Icons.person_outline,
            "Edit Profile",
            onTap: () => Get.toNamed('/edit-profile'),
          ), // <-- NAVIGASI
          _buildMenuItem(
            Icons.storefront_outlined,
            "Informasi Usaha",
            onTap: () => Get.toNamed('/business-info'),
          ), // <-- NAVIGASI
          _buildMenuItem(
            Icons.settings_outlined,
            "Pengaturan",
            onTap: () => Get.toNamed('/settings'),
          ), // <-- NAVIGASI
          _buildMenuItem(
            Icons.download_outlined,
            "Backup Data",
            onTap: () => Get.toNamed('/backup-data'),
          ), // <-- NAVIGASI
          _buildMenuItem(
            Icons.chat_bubble_outline,
            "Bantuan & Support",
            onTap: () => Get.toNamed('/help-support'),
          ), // <-- NAVIGASI
          _buildMenuItem(
            Icons.share_outlined,
            "Bagikan Aplikasi",
            hasDivider: false,
            onTap: controller.shareApp, // <-- PANGGIL FUNGSI SHARE
          ),
        ],
      ),
    );
  }

  // WIDGET TEMPLATE UNTUK SATU ITEM MENU
  Widget _buildMenuItem(
    IconData icon,
    String title, {
    bool hasDivider = true,
    VoidCallback? onTap,
  }) {
    return Column(
      children: [
        ListTile(
          onTap: onTap,
          leading: Icon(icon, color: Colors.grey[700], size: 24),
          title: Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 6,
          ),
        ),
        if (hasDivider)
          Divider(
            height: 1,
            color: Colors.grey[200],
            indent: 20,
            endIndent: 20,
          ),
      ],
    );
  }

  // WIDGET UNTUK KARTU LOGOUT
  Widget _buildLogoutCard(Color redColor) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      shape: RoundedRectangleBorder(
        // <-- PERBAIKAN DI SINI
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: Colors.grey[200]!,
        ), // <-- Pindahkan border ke sini
      ),
      elevation: 0,
      // decoration: ... HAPUS BARIS INI
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        // ...
        onTap: controller.logout,
        leading: Icon(Icons.logout, color: redColor, size: 24),
        title: Text(
          "Keluar",
          style: TextStyle(
            fontSize: 16,
            color: redColor,
            fontWeight: FontWeight.w500,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      ),
    );
  }

  // WIDGET UNTUK FOOTER
  Widget _buildFooter() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        children: [
          Text(
            "SupplyChain UMKM v1.0.0",
            style: TextStyle(color: Colors.grey[500], fontSize: 12),
          ),
          const SizedBox(height: 4),
          Text(
            "© 2024 All rights reserved",
            style: TextStyle(color: Colors.grey[500], fontSize: 12),
          ),
        ],
      ),
    );
  }
}

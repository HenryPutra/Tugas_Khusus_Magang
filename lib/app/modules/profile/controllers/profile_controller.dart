import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fesyen_umkm/app/routes/app_pages.dart'; // Pastikan path ini benar
import 'package:share_plus/share_plus.dart';

class ProfileController extends GetxController {
  // Fungsi untuk menangani proses logout
  void logout() {
    Get.defaultDialog(
      title: "Keluar",
      middleText: "Apakah Anda yakin ingin keluar?",
      confirm: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          // <-- DIPERBAIKI: Tambahkan foregroundColor untuk mengubah warna teks
          foregroundColor: Colors.white,
          textStyle: const TextStyle(fontWeight: FontWeight.bold),
        ),
        onPressed: () {
          // Di sini Anda bisa menambahkan logika hapus session/token

          // Navigasi ke halaman Login dan hapus semua halaman sebelumnya
          Get.offAllNamed(Routes.LOGIN);
        },
        child: const Text("Ya, Keluar"),
      ),
      cancel: OutlinedButton(
        onPressed: () => Get.back(),
        child: const Text("Batal"),
      ),
    );
  } // <-- Tutup kurung kurawal untuk fungsi logout SEHARUSNYA DI SINI

  // Fungsi untuk membagikan aplikasi (PINDAHKAN KE LUAR FUNGSI LOGOUT)
  void shareApp() {
    // Ganti teks dan link sesuai aplikasi Anda
    String appLink =
        "https://play.google.com/store/apps/details?id=com.example.supplychain_app"; // Contoh link Play Store
    String shareText =
        "Coba aplikasi SupplyChain UMKM untuk mengelola bisnis Anda!\n$appLink";

    Share.share(shareText);
  }
} // <-- Tutup kurung kurawal untuk class ProfileController

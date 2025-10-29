import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NewPasswordController extends GetxController {
  late TextEditingController newPasswordController;
  late TextEditingController confirmPasswordController;

  // State untuk mengontrol visibilitas password
  var isPasswordHidden = true.obs;
  var isConfirmPasswordHidden = true.obs;

  @override
  void onInit() {
    super.onInit();
    newPasswordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  void onClose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  // Fungsi untuk menyimpan password baru
  void saveNewPassword() {
    String newPassword = newPasswordController.text;
    String confirmPassword = confirmPasswordController.text;

    // 1. Cek apakah password cocok
    if (newPassword != confirmPassword) {
      Get.snackbar(
        "Gagal",
        "Konfirmasi password tidak cocok.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // 2. Cek kriteria password (contoh validasi sederhana)
    if (!_isPasswordCompliant(newPassword)) {
      Get.snackbar(
        "Password Lemah",
        "Password tidak memenuhi kriteria keamanan.",
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    // Jika semua validasi lolos
    print("Password baru disimpan: $newPassword");
    Get.snackbar(
      "Berhasil",
      "Password Anda telah berhasil diubah.",
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );

    // Arahkan kembali ke halaman login
    Get.offAllNamed('/login');
  }

  // Helper function untuk validasi kriteria password
  bool _isPasswordCompliant(String password) {
    if (password.length < 8) return false;
    if (!password.contains(RegExp(r'[A-Za-z]'))) return false;
    if (!password.contains(RegExp(r'[0-9]'))) return false;
    if (!password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) return false;
    return true;
  }
}

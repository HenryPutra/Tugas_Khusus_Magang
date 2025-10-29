import 'package:flutter/material.dart';
import 'package:get/get.dart';
// Import the new package
import 'package:flutter_email_sender/flutter_email_sender.dart';

class ForgotPasswordController extends GetxController {
  late TextEditingController emailController;

  @override
  void onInit() {
    super.onInit();
    emailController = TextEditingController();
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }

  // Fungsi untuk mengirim link reset
  void sendResetLink() {
    String email = emailController.text;
    if (email.isNotEmpty && GetUtils.isEmail(email)) {
      print("Sending reset link to: $email");
      Get.toNamed('/email-sent', parameters: {'email': email});
    } else {
      Get.snackbar(
        "Error",
        "Silakan masukkan alamat email yang valid.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  // Fungsi untuk membuka aplikasi email (UPDATED)
  void contactSupport() async {
    final Email email = Email(
      body: '', // Isi email bisa dikosongkan
      subject: 'Bantuan Lupa Password',
      recipients: ['support@umkm.com'], // Alamat email support Anda
      isHTML: false,
    );

    try {
      await FlutterEmailSender.send(email);
    } catch (error) {
      Get.snackbar(
        "Error",
        "Tidak dapat membuka aplikasi email.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}

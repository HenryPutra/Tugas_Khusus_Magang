import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/email_sent_controller.dart';

class EmailSentView extends GetView<EmailSentController> {
  const EmailSentView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF4A43EC);
    const Color secondaryColor = Color(0xFF8C49F3);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [primaryColor, secondaryColor],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeader(),
                const SizedBox(height: 30),
                _buildInfoCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.storefront_outlined,
            color: Color(0xFF4A43EC),
            size: 48,
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          "Email Terkirim!",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          "Kami telah mengirim link reset password",
          style: TextStyle(fontSize: 16, color: Colors.white70),
        ),
      ],
    );
  }

  Widget _buildInfoCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            "Cek Email Anda",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            "Kami sudah mengirim instruksi reset password ke:",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey[600], fontSize: 14),
          ),
          const SizedBox(height: 20),
          _buildEmailDisplay(),
          const SizedBox(height: 20),
          _buildInstructionsBox(),
          const SizedBox(height: 24),
          _buildPrimaryButton(),
          const SizedBox(height: 12),
          _buildSecondaryButton(),

          // Tombol Simulasi ini masih OK
          ElevatedButton(
            onPressed: () => Get.toNamed('/new-password'),
            child: const Text("Simulasi Klik Link Email"),
          ),

          const SizedBox(height: 16),
          _buildSignInLink(),
        ],
      ),
    );
  }

  Widget _buildEmailDisplay() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Center(
        child: Obx(
          () => Text(
            controller.email.value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.grey[800],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInstructionsBox() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F4FF), // Warna biru sangat muda
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.notifications_outlined, color: Color(0xFF4A43EC)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Petunjuk:",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),
                const SizedBox(height: 8),
                _buildInstructionPoint("Cek folder inbox dan spam"),
                _buildInstructionPoint("Link berlaku selama 1 jam"),
                _buildInstructionPoint("Klik link untuk reset password"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInstructionPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("• ", style: TextStyle(color: Colors.grey)),
          Expanded(
            child: Text(text, style: const TextStyle(color: Colors.grey)),
          ),
        ],
      ),
    );
  }

  Widget _buildPrimaryButton() {
    return ElevatedButton(
      // KOREKSI 2: Fungsi openEmailApp sudah dihapus, jadi kita set ke null
      // Ini akan membuat tombolnya non-aktif (disabled) secara otomatis.
      onPressed: null,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF4A43EC),
        disabledBackgroundColor: Colors.grey, // Warna saat tombol non-aktif
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: const Text(
        "Buka Email Saya",
        style: TextStyle(fontSize: 18, color: Colors.white),
      ),
    );
  }

  Widget _buildSecondaryButton() {
    return OutlinedButton(
      onPressed: controller.resendEmail,
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.grey[800],
        side: BorderSide(color: Colors.grey[300]!),
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: const Text("Kirim Ulang Email", style: TextStyle(fontSize: 18)),
    );
  }

  Widget _buildSignInLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "Sudah ingat password? ",
          style: TextStyle(color: Colors.grey),
        ),
        GestureDetector(
          onTap: controller.backToLogin,
          child: const Text(
            "Masuk di sini",
            style: TextStyle(
              color: Color(0xFF4A43EC),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}

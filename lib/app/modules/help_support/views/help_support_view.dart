import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart'; // Import url_launcher
import '../controllers/help_support_controller.dart';

class HelpSupportView extends GetView<HelpSupportController> {
  const HelpSupportView({Key? key}) : super(key: key);

  // Helper function to launch URL
  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      Get.snackbar(
        "Error",
        "Tidak dapat membuka link.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  // Helper function to launch Email
  Future<void> _launchEmail(String email) async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: email,
      queryParameters: {'subject': 'Bantuan Aplikasi SupplyChain UMKM'},
    );
    if (!await launchUrl(emailLaunchUri)) {
      Get.snackbar(
        "Error",
        "Tidak dapat membuka aplikasi email.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF4A43EC);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          'Bantuan & Support',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 0.5,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Icon(Icons.help_outline, size: 48, color: primaryColor),
                  const SizedBox(height: 16),
                  const Text(
                    "Butuh Bantuan?",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Tim support kami siap membantu Anda.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey[700], fontSize: 15),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildHelpOption(
            icon: Icons.email_outlined,
            title: "Email Support",
            subtitle: "support@supplychainumkm.com",
            onTap: () => _launchEmail("support@supplychainumkm.com"),
          ),
          _buildHelpOption(
            icon: Icons.chat_bubble_outline,
            title: "Live Chat (WhatsApp)",
            subtitle: "+62 812 0000 0000",
            onTap: () => _launchUrl(
              "https://wa.me/6281200000000",
            ), // Ganti dengan nomor WA
          ),
          _buildHelpOption(
            icon: Icons.menu_book_outlined,
            title: "Panduan Pengguna",
            subtitle: "Pelajari cara menggunakan aplikasi",
            onTap: () => _launchUrl(
              "https://docs.supplychainumkm.com",
            ), // Ganti dengan link docs
          ),
          _buildHelpOption(
            icon: Icons.quiz_outlined,
            title: "FAQ (Pertanyaan Umum)",
            subtitle: "Temukan jawaban cepat",
            onTap: () => _launchUrl(
              "https://faq.supplychainumkm.com",
            ), // Ganti dengan link FAQ
          ),
        ],
      ),
    );
  }

  // Helper Widget untuk opsi bantuan
  Widget _buildHelpOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 0.5,
      child: ListTile(
        leading: Icon(icon, color: Colors.grey[700]),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        subtitle: Text(subtitle, style: TextStyle(color: Colors.grey[600])),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
        onTap: onTap,
      ),
    );
  }
}

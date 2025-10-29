import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Palet Warna
    const Color primaryColor = Color(0xFF4A43EC);
    const Color secondaryColor = Color(0xFF8C49F3);
    const Color cardColor = Colors.white;
    const Color textColor = Color(0xFF333333);
    const Color hintColor = Colors.grey;
    const Color iconColor = Colors.grey;

    return Scaffold(
      body: Container(
        // 1. Latar Belakang Gradient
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
                // 2. Bagian Header (Logo dan Teks)
                _buildHeader(),
                const SizedBox(height: 40),

                // 3. Kartu Form Login
                _buildLoginFormCard(
                  cardColor,
                  textColor,
                  iconColor,
                  hintColor,
                  primaryColor,
                ),
                const SizedBox(height: 24),

                // 4. Teks Daftar
                _buildRegisterText(primaryColor),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget untuk Header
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
          "SupplyChain UMKM",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          "Kelola supply chain dengan mudah",
          style: TextStyle(fontSize: 16, color: Colors.white70),
        ),
      ],
    );
  }

  // Widget untuk Kartu Form
  Widget _buildLoginFormCard(
    Color cardColor,
    Color textColor,
    Color iconColor,
    Color hintColor,
    Color primaryColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: cardColor,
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
          Text(
            "Masuk",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          const SizedBox(height: 24),
          _buildTextField(
            controller: controller.emailController,
            labelText: "Email", // Menggunakan labelText
            prefixIcon: Icons.email_outlined,
            iconColor: iconColor,
          ),
          const SizedBox(height: 16),
          _buildTextField(
            controller: controller.passwordController,
            labelText: "Password", // Menggunakan labelText
            prefixIcon: Icons.lock_outline,
            isPassword: true,
            iconColor: iconColor,
          ),
          const SizedBox(height: 16),
          _buildOptions(hintColor, primaryColor),
          const SizedBox(height: 24),
          _buildLoginButton(primaryColor),
        ],
      ),
    );
  }

  // Widget untuk Text Field
  Widget _buildTextField({
    required TextEditingController controller,
    required String labelText,
    required IconData prefixIcon,
    required Color iconColor,
    bool isPassword = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: Icon(prefixIcon, color: iconColor),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: Colors.grey[100],
      ),
    );
  }

  // Widget untuk Opsi "Ingat Saya" dan "Lupa Password"
  Widget _buildOptions(Color hintColor, Color primaryColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Obx(
              () => Checkbox(
                value: controller.rememberMe.value,
                onChanged: (value) {
                  controller.rememberMe.value = value ?? false;
                },
                activeColor: primaryColor,
              ),
            ),
            Text("Ingat Saya", style: TextStyle(color: hintColor)),
          ],
        ),
        TextButton(
          onPressed: () {
            // Navigasi ke halaman forgot password
            Get.toNamed('/forgot-password');
          },
          child: Text("Lupa Password?", style: TextStyle(color: primaryColor)),
        ),
      ],
    );
  }

  // Widget untuk Tombol Login
  Widget _buildLoginButton(Color primaryColor) {
    return ElevatedButton(
      onPressed: controller.login,
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 5,
      ),
      child: const Text(
        "Masuk",
        style: TextStyle(
          fontSize: 18,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // Widget untuk teks pendaftaran
  Widget _buildRegisterText(Color primaryColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "Belum punya akun? ",
          style: TextStyle(color: Colors.white70),
        ),
        TextButton(
          onPressed: () {
            Get.toNamed('/register');
          },
          child: Text(
            "Daftar sekarang",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.underline,
              decorationColor: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/settings_controller.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          'Pengaturan',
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
          SettingSwitchTile(
            title: "Notifikasi Stok Menipis",
            subtitle: "Dapatkan notifikasi jika stok produk hampir habis",
            icon: Icons.notifications_active_outlined,
            initialValue: true, // Contoh
            onChanged: (value) {
              print("Notifikasi Stok: $value");
            },
          ),
          SettingSwitchTile(
            title: "Notifikasi Pesanan Baru",
            subtitle: "Dapatkan notifikasi saat ada pesanan baru masuk",
            icon: Icons.shopping_cart_checkout_outlined,
            initialValue: true, // Contoh
            onChanged: (value) {
              print("Notifikasi Pesanan: $value");
            },
          ),
          SettingSwitchTile(
            title: "Notifikasi Update Harga",
            subtitle:
                "Dapatkan notifikasi jika ada perubahan harga dari supplier",
            icon: Icons.price_change_outlined,
            initialValue: false, // Contoh
            onChanged: (value) {
              print("Notifikasi Harga: $value");
            },
          ),
          ListTile(
            // Contoh menu non-switch
            leading: Icon(Icons.lock_reset_outlined, color: Colors.grey[700]),
            title: const Text("Ubah Password"),
            onTap: () {
              // Navigasi ke halaman ubah password
            },
          ),
        ],
      ),
    );
  }
}

// Helper Widget untuk Switch Tile
class SettingSwitchTile extends StatefulWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool initialValue;
  final ValueChanged<bool> onChanged;

  const SettingSwitchTile({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.initialValue,
    required this.onChanged,
  }) : super(key: key);

  @override
  State<SettingSwitchTile> createState() => _SettingSwitchTileState();
}

class _SettingSwitchTileState extends State<SettingSwitchTile> {
  late bool _switchValue;

  @override
  void initState() {
    super.initState();
    _switchValue = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF4A43EC);
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 0.5,
      child: SwitchListTile(
        secondary: Icon(widget.icon, color: Colors.grey[700]),
        title: Text(
          widget.title,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        subtitle: Text(
          widget.subtitle,
          style: TextStyle(color: Colors.grey[600], fontSize: 13),
        ),
        value: _switchValue,
        onChanged: (value) {
          setState(() {
            _switchValue = value;
          });
          widget.onChanged(value);
        },
        activeColor: primaryColor,
      ),
    );
  }
}

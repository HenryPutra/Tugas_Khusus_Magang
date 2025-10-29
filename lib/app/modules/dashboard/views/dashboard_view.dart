import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/dashboard_controller.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSummaryGrid(),
            const SizedBox(height: 20),
            _buildSectionTitle("Aksi Cepat"),
            const SizedBox(height: 12),
            _buildQuickActions(),
            const SizedBox(height: 20),
            _buildLowStockAlert(),
            const SizedBox(height: 20),
            _buildSectionTitle("Aktivitas Terbaru"),
            const SizedBox(height: 12),
            _buildRecentActivityCard(),
          ],
        ),
      ),
    );
  }

  // WIDGET-WIDGET PEMBANTU

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: const Color(0xFF4A43EC),
      elevation: 0,
      title: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Hai, Henry!",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            "Toko Fashion Vye",
            style: TextStyle(fontSize: 14, color: Colors.white70),
          ),
        ],
      ),
      actions: [
        Stack(
          alignment: Alignment.topRight,
          children: [
            IconButton(
              onPressed: () {
                Get.toNamed('/notification');
              },
              icon: const Icon(
                Icons.notifications,
                color: Colors.white,
                size: 28,
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 8, right: 8),
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              child: const Text(
                '3',
                style: TextStyle(color: Colors.white, fontSize: 10),
              ),
            ),
          ],
        ),
        IconButton(
          onPressed: () {
            Get.toNamed('/profile');
          },
          icon: const Icon(Icons.account_circle, color: Colors.white, size: 28),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildSummaryGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.8,
      children: [
        _buildSummaryCard(
          "Total Produk",
          "156",
          Icons.inventory_2_outlined,
          const Color(0xFFE0F2FE),
        ),
        _buildSummaryCard(
          "Stock Menipis",
          "8",
          Icons.notifications_active_outlined,
          const Color(0xFFFEE2E2),
          borderColor: Colors.red,
        ),
        _buildSummaryCard(
          "Supplier Aktif",
          "24",
          Icons.groups_outlined,
          const Color(0xFFDCFCE7),
          borderColor: Colors.green,
        ),
        _buildSummaryCard(
          "Penghematan",
          "2.4M",
          Icons.trending_up,
          const Color(0xFFF3E8FF),
          borderColor: Colors.purple,
        ),
      ],
    );
  }

  Widget _buildSummaryCard(
    String title,
    String value,
    IconData icon,
    Color iconBgColor, {
    Color? borderColor,
  }) {
    return Card(
      color: Colors.white, // <-- DIPERBAIKI
      elevation: 0.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            left: BorderSide(color: borderColor ?? Colors.blue, width: 4),
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: iconBgColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    size: 18,
                    color: borderColor ?? Colors.blue,
                  ),
                ),
              ],
            ),
            Text(
              value,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    return Row(
      children: [
        Expanded(
          child: _buildActionCard(
            "Buat Pesanan",
            "Order dari Supplier",
            Icons.shopping_cart_outlined, // <-- Perbaiki: Kirim IconData
            const Color(0xFFE0F2FE), // Warna Latar Belakang
            iconColor: Colors.blue[700]!, // <-- Tambahkan: Warna Ikon
            onTap: () {
              Get.toNamed('/order');
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildActionCard(
            "Cari Supplier",
            "Temukan supplier baru",
            Icons.search, // <-- Perbaiki: Kirim IconData
            const Color(0xFFE0F8E9), // Warna Latar Belakang
            iconColor: Colors.green[700]!, // <-- Tambahkan: Warna Ikon
            onTap: () {
              Get.toNamed('/supplier');
            },
          ),
        ),
      ],
    );
  }

  Widget _buildActionCard(
    String title,
    String subtitle,
    IconData icon,
    Color iconBgColor, {
    required Color iconColor, // <-- TAMBAHKAN INI
    VoidCallback? onTap,
  }) {
    return Card(
      color: Colors.white,
      elevation: 0.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                // GUNAKAN PARAMETER BARU DI SINI
                child: Icon(icon, color: iconColor), // <-- PERBAIKI DI SINI
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLowStockAlert() {
    return Card(
      elevation: 0.5,
      color: const Color(0xFFFFF1F1), // <-- INI SUDAH BENAR
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Colors.red),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                const Icon(Icons.notifications, color: Colors.red),
                const SizedBox(width: 8),
                const Text(
                  "Stock Menipis!",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildLowStockItem("Benang Polyester", "8"),
            const Divider(),
            _buildLowStockItem("Kain Katun Premium", "12"),
            const Divider(),
            InkWell(
              onTap: () {},
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Lihat Semua",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_forward, size: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLowStockItem(String name, String stock) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name),
          Text(
            "Sisa $stock",
            style: const TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentActivityCard() {
    return Card(
      color: Colors.white, // <-- DIPERBAIKI
      elevation: 0.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildActivityItem(
              const Color(0xFF22C55E),
              "Pesanan #001 selesai",
              "5 menit lalu",
            ),
            const SizedBox(height: 16),
            _buildActivityItem(
              const Color(0xFF3B82F6),
              "Supplier baru ditambahkan",
              "1 jam lalu",
            ),
            const SizedBox(height: 16),
            _buildActivityItem(
              const Color(0xFFF97316),
              "Update harga dari CV Manik Indah",
              "3 jam lalu",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityItem(Color color, String title, String time) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 12),
        Expanded(child: Text(title)),
        Text(time, style: TextStyle(color: Colors.grey[500], fontSize: 12)),
      ],
    );
  }
}

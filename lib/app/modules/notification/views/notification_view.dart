import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/notification_controller.dart';

class NotificationView extends GetView<NotificationController> {
  const NotificationView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Definisikan warna-warna utama dari gambar
    const Color primaryColor = Color(0xFF4A43EC);
    const Color redAlert = Color(0xFFEF4444);
    const Color greenOrder = Color(0xFF22C55E);
    const Color yellowPrice = Color(0xFFEAB308);
    const Color blueInfo = Color(0xFF3B82F6);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        // 1. Tombol Close (X)
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        // 2. Judul
        title: const Text(
          'Notifikasi',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        // 3. Tombol Aksi "Tandai Semua"
        actions: [
          TextButton(
            onPressed: controller.markAllAsRead,
            child: const Text(
              "Tandai Semua Dibaca",
              style: TextStyle(
                color: primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
        // 4. Tab Bar
        bottom: TabBar(
          controller: controller.tabController,
          tabs: controller.myTabs,
          isScrollable: true,
          labelColor: primaryColor,
          unselectedLabelColor: Colors.grey[600],
          indicatorColor: primaryColor,
          indicatorWeight: 3.0,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      // 5. Isi dari Tab
      body: TabBarView(
        controller: controller.tabController,
        children: [
          // Tab "Semua"
          _buildNotificationList(redAlert, greenOrder, yellowPrice, blueInfo),

          // Tab "Alert" (Hanya Stok Menipis)
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildNotificationItem(
                color: redAlert,
                icon: Icons.notifications_outlined,
                title: "Stok Menipis!",
                subtitle: "Benang Polyester tinggal 5 pcs",
                time: "5 menit lalu",
              ),
            ],
          ),

          // Tab "Pesanan" (Hanya Pesanan Baru)
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildNotificationItem(
                color: greenOrder,
                icon: Icons.shopping_cart_outlined,
                title: "Pesanan Baru",
                subtitle: "Pesanan #001 dari Toko Kain Merdeka",
                time: "1 jam lalu",
              ),
            ],
          ),

          // Tab "Harga" (Hanya Update Harga)
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildNotificationItem(
                color: yellowPrice,
                icon: Icons.trending_up_outlined,
                title: "Update Harga",
                subtitle: "Harga kain batik turun 10%",
                time: "3 jam lalu",
              ),
            ],
          ),

          // Tab "Info" (Hanya Tips Bisnis)
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildNotificationItem(
                color: blueInfo,
                icon: Icons.lightbulb_outline,
                title: "Tips Bisnis",
                subtitle: "Cara mengoptimalkan stok barang",
                time: "1 hari lalu",
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Widget untuk menampilkan list notifikasi (SEMUA)
  Widget _buildNotificationList(
    Color red,
    Color green,
    Color yellow,
    Color blue,
  ) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildNotificationItem(
          color: red,
          icon: Icons.notifications_outlined,
          title: "Stok Menipis!",
          subtitle: "Benang Polyester tinggal 5 pcs",
          time: "5 menit lalu",
        ),
        _buildNotificationItem(
          color: green,
          icon: Icons.shopping_cart_outlined,
          title: "Pesanan Baru",
          subtitle: "Pesanan #001 dari Toko Kain Merdeka",
          time: "1 jam lalu",
        ),
        _buildNotificationItem(
          color: yellow,
          icon: Icons.trending_up_outlined,
          title: "Update Harga",
          subtitle: "Harga kain batik turun 10%",
          time: "3 jam lalu",
        ),
        _buildNotificationItem(
          color: blue,
          icon: Icons.lightbulb_outline,
          title: "Tips Bisnis",
          subtitle: "Cara mengoptimalkan stok barang",
          time: "1 hari lalu",
        ),
      ],
    );
  }

  // Widget template untuk satu item notifikasi
  Widget _buildNotificationItem({
    required Color color,
    required IconData icon,
    required String title,
    required String subtitle,
    required String time,
  }) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey[200]!),
      ),
      clipBehavior: Clip.antiAlias,
      elevation: 0,
      // 1. Bungkus Row dengan IntrinsicHeight
      child: IntrinsicHeight(
        child: Row(
          // 2. Tambahkan CrossAxisAlignment.stretch
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 3. Garis Warna di Kiri (Sekarang akan meregang)
            Container(width: 6, color: color),

            // 4. Ikon
            Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  // 5. Perbaiki withValues menjadi withOpacity
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 24),
              ),
            ),

            // 6. Teks Konten
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center, // Pusatkan teks
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(color: Colors.grey[700], fontSize: 14),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      time,
                      style: TextStyle(color: Colors.grey[500], fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 16), // Padding di sebelah kanan
          ],
        ),
      ),
    );
  }
}

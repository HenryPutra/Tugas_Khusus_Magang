import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fesyen_umkm/app/modules/order/order_model.dart'; // Ganti path ini jika perlu
import '../controllers/order_detail_controller.dart';

class OrderDetailView extends GetView<OrderDetailController> {
  const OrderDetailView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF4A43EC);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Detail Pesanan',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: Obx(
        // Gunakan Obx untuk merefresh UI setelah data order didapat
        () {
          // Tampilkan loading jika data belum siap
          if (controller.order.value == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final order = controller.order.value!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Kartu Info Supplier
                Card(
                  color: Colors.white, // <-- DITAMBAHKAN
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 1,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              order.id,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            _buildStatusTag(order.status),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          order.date,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                        const Divider(height: 24),
                        Text(
                          order.supplier,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Total ${order.itemCount} items",
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "Rp ${order.price}",
                          style: const TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Kartu Status Pengiriman
                Card(
                  color: Colors.white, // <-- DITAMBAHKAN
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 1,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Status Pengiriman",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 20),
                        _buildStatusTracker(order.status),
                      ],
                    ),
                  ),
                ),

                // Placeholder untuk Daftar Produk
                Card(
                  color: Colors.white, // <-- DITAMBAHKAN
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 1,
                  child: const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Daftar Produk",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 16),
                        // Di sini Anda bisa membuat ListView.builder
                        // untuk menampilkan item-item di dalam pesanan
                        ListTile(
                          title: Text("Produk 1 (Contoh)"),
                          subtitle: Text("3 pcs x Rp 150,000"),
                        ),
                        ListTile(
                          title: Text("Produk 2 (Contoh)"),
                          subtitle: Text("2 pcs x Rp 112,500"),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // --- Helper Widgets (Dicopy dari OrderView) ---

  Widget _buildStatusTag(OrderStatus status) {
    String text;
    Color color;
    switch (status) {
      case OrderStatus.Selesai:
        text = "Selesai";
        color = Colors.green;
        break;
      case OrderStatus.Kirim:
        text = "Dikirim";
        color = Colors.blue;
        break;
      case OrderStatus.Proses:
        text = "Proses";
        color = Colors.orange;
        break;
      case OrderStatus.Pending:
        text = "Pending";
        color = Colors.grey;
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildStatusTracker(OrderStatus status) {
    bool dikonfirmasi =
        status == OrderStatus.Pending ||
        status == OrderStatus.Proses ||
        status == OrderStatus.Kirim ||
        status == OrderStatus.Selesai;
    bool diproses =
        status == OrderStatus.Proses ||
        status == OrderStatus.Kirim ||
        status == OrderStatus.Selesai;
    bool dikirim = status == OrderStatus.Kirim || status == OrderStatus.Selesai;
    bool selesai = status == OrderStatus.Selesai;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildStatusStep(
          "Dikonfirmasi",
          dikonfirmasi ? const Color(0xFF4A43EC) : Colors.grey[400]!,
        ),
        _buildStatusStep(
          "Diproses",
          diproses ? const Color(0xFF4A43EC) : Colors.grey[400]!,
        ),
        _buildStatusStep(
          "Dikirim",
          dikirim ? const Color(0xFF4A43EC) : Colors.grey[400]!,
        ),
        _buildStatusStep("Selesai", selesai ? Colors.green : Colors.grey[400]!),
      ],
    );
  }

  Widget _buildStatusStep(String title, Color color) {
    return Row(
      children: [
        Icon(Icons.circle, size: 12, color: color),
        const SizedBox(width: 6),
        Text(
          title,
          style: TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

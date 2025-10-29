import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fesyen_umkm/app/modules/supplier/supplier_model.dart';
import 'package:fesyen_umkm/app/modules/inventory/product_model.dart';
import '../controllers/create_order_controller.dart';

class CreateOrderView extends GetView<CreateOrderController> {
  const CreateOrderView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF4A43EC);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Buat Pesanan Baru',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: Form(
        // Bungkus dengan Form
        key: controller.formKey, // Gunakan GlobalKey
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Dropdown Pilih Supplier
              _buildSupplierDropdown(),
              const SizedBox(height: 20),

              // 2. Judul Daftar Produk (Hanya muncul jika supplier dipilih)
              Obx(
                () => controller.selectedSupplier.value != null
                    ? const Text(
                        "Pilih Produk",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    : const SizedBox.shrink(),
              ), // Kosong jika belum pilih supplier
              const SizedBox(height: 12),

              // 3. Daftar Produk (Scrollable)
              Expanded(
                child: Obx(() {
                  if (controller.selectedSupplier.value == null) {
                    return const Center(
                      child: Text("Silakan pilih supplier terlebih dahulu."),
                    );
                  }
                  if (controller.availableProducts.isEmpty) {
                    return const Center(
                      child: Text("Supplier ini belum memiliki produk."),
                    );
                  }
                  // Tampilkan list produk jika ada
                  return ListView.builder(
                    itemCount: controller.availableProducts.length,
                    itemBuilder: (context, index) {
                      final product = controller.availableProducts[index];
                      return _buildProductItem(product);
                    },
                  );
                }),
              ),
              const SizedBox(height: 16),

              // 4. Tombol Simpan
              ElevatedButton(
                onPressed: controller.createOrder,
                child: const Text("Simpan Pesanan"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // WIDGET UNTUK DROPDOWN SUPPLIER
  Widget _buildSupplierDropdown() {
    return DropdownButtonFormField<Supplier>(
      value: controller.selectedSupplier.value,
      items: controller.allSuppliers.map((Supplier supplier) {
        return DropdownMenuItem<Supplier>(
          value: supplier,
          child: Text(supplier.name),
        );
      }).toList(),
      onChanged: controller.selectSupplier,
      decoration: InputDecoration(
        labelText: 'Pilih Supplier',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.white,
      ),
      // Validasi agar tidak kosong
      validator: (value) {
        if (value == null) {
          return 'Supplier harus dipilih';
        }
        return null;
      },
      hint: const Text('Pilih Supplier'),
    );
  }

  // WIDGET UNTUK SATU ITEM PRODUK DI LIST
  Widget _buildProductItem(Product product) {
    const Color primaryColor = Color(0xFF4A43EC);
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        child: Row(
          children: [
            // Kolom Info Produk (Nama & Harga)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Rp ${product.price}",
                    style: const TextStyle(color: primaryColor, fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            // Kolom Aksi (Tombol +/- dan Jumlah)
            Obx(
              // Bungkus dengan Obx agar jumlah update
              () {
                final bool isSelected = controller.isProductSelected(
                  product.id,
                );
                final int quantity = controller.getQuantity(product.id);

                return Row(
                  children: [
                    // Tombol Kurang (Muncul jika sudah dipilih)
                    if (isSelected)
                      IconButton(
                        icon: const Icon(
                          Icons.remove_circle_outline,
                          color: Colors.red,
                        ),
                        onPressed: () =>
                            controller.decrementQuantity(product.id),
                        constraints:
                            const BoxConstraints(), // Hapus padding default
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),

                    // Tampilan Jumlah (Muncul jika sudah dipilih)
                    if (isSelected)
                      Text(
                        quantity.toString(),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                    // Tombol Tambah
                    IconButton(
                      icon: Icon(
                        isSelected
                            ? Icons.add_circle_outline
                            : Icons.add_box_outlined,
                        color: primaryColor,
                      ),
                      onPressed: () => controller.incrementQuantity(product.id),
                      constraints:
                          const BoxConstraints(), // Hapus padding default
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

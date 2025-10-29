import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fesyen_umkm/app/modules/inventory/product_model.dart';
import '../controllers/inventory_controller.dart';

class InventoryView extends GetView<InventoryController> {
  const InventoryView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildFilterChips(),
          _buildSummaryCards(),
          const Divider(height: 1),
          // Daftar produk yang bisa di-scroll
          Expanded(
            child: Obx(
              () => ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.filteredProducts.length,
                itemBuilder: (context, index) {
                  final product = controller.filteredProducts[index];
                  return _buildProductItemCard(product);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  // WIDGET UNTUK APP BAR
  PreferredSizeWidget _buildAppBar() {
    const Color primaryColor = Color(0xFF4A43EC);
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      title: const Text(
        'Inventory',
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ElevatedButton.icon(
            onPressed: controller.goToAddProduct,
            icon: const Icon(Icons.add, size: 20),
            label: const Text("Tambah"),
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // WIDGET UNTUK SEARCH BAR
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        decoration: InputDecoration(
          hintText: "Cari produk",
          prefixIcon: Icon(Icons.search, color: Colors.grey[500]),
          suffixIcon: Icon(Icons.filter_list, color: Colors.grey[500]),
          filled: true,
          fillColor: const Color(0xFFF4F6F9),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  // WIDGET UNTUK FILTER CHIPS
  Widget _buildFilterChips() {
    return Container(
      height: 50,
      padding: const EdgeInsets.only(left: 16, bottom: 12),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: controller.filterChips.length,
        itemBuilder: (context, index) {
          return Obx(() {
            final isSelected = controller.selectedChipIndex.value == index;
            return Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: ChoiceChip(
                label: Text(controller.filterChips[index]),
                selected: isSelected,
                onSelected: (selected) {
                  controller.changeChipIndex(index);
                },
                backgroundColor: Colors.grey[100],
                selectedColor: const Color(0xFFE0E7FF),
                labelStyle: TextStyle(
                  color: isSelected ? const Color(0xFF4A43EC) : Colors.black,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: BorderSide(
                    color: isSelected
                        ? const Color(0xFF4A43EC)
                        : Colors.grey[300]!,
                  ),
                ),
              ),
            );
          });
        },
      ),
    );
  }

  // WIDGET UNTUK KARTU RINGKASAN (SUMMARY)
  Widget _buildSummaryCards() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Row(
        children: [
          _buildSummaryCard("Total Produk", controller.totalProduk.toString()),
          const SizedBox(width: 12),
          _buildSummaryCard(
            "Stok Menipis",
            controller.stokMenipis.toString(),
            isDanger: true,
          ),
          const SizedBox(width: 12),
          _buildSummaryCard("Kategori", controller.totalKategori.toString()),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(
    String title,
    String value, {
    bool isDanger = false,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: isDanger ? Colors.red : Colors.black,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(color: Colors.grey[600], fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  // WIDGET TEMPLATE UNTUK SATU ITEM PRODUK
  Widget _buildProductItemCard(Product product) {
    const Color primaryColor = Color(0xFF4A43EC);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 1,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              children: [
                // Ikon
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  // Ganti dengan Icon() atau Image.asset()
                  child: Icon(Icons.widgets_outlined, color: Colors.grey[700]),
                ),
                const SizedBox(width: 12),
                // Info Produk
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        product.supplier,
                        style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Rp ${product.price}",
                        style: const TextStyle(
                          color: primaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
                // Stok
                _buildStockTag(product.stock, product.status),
              ],
            ),
            // Tampilkan peringatan jika stok habis/menipis
            if (product.status != StockStatus.Aman) _buildLowStockWarning(),
            const SizedBox(height: 12),
            // Tombol
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => controller.goToUpdateStock(product),
                    icon: const Icon(Icons.edit, size: 18),
                    label: const Text("Update Stok"),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black,
                      side: BorderSide(color: Colors.grey[300]!),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => controller.goToCreateOrder(product),
                    icon: const Icon(Icons.shopping_cart, size: 18),
                    label: const Text("Tambah"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // WIDGET UNTUK TAG STOK
  Widget _buildStockTag(int stock, StockStatus status) {
    Color color;
    switch (status) {
      case StockStatus.Aman:
        color = Colors.green;
        break;
      case StockStatus.Menipis:
        color = Colors.orange;
        break;
      case StockStatus.Habis:
        color = Colors.red;
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        "Stok: $stock",
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  // WIDGET UNTUK PERINGATAN STOK MENIPIS
  Widget _buildLowStockWarning() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      margin: const EdgeInsets.only(top: 12),
      decoration: BoxDecoration(
        color: Colors.red[50],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: Colors.red[700], size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              "Stok menipis! Pertimbangkan untuk reorder.",
              style: TextStyle(color: Colors.red[700], fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

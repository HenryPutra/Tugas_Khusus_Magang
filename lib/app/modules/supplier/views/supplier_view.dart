import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fesyen_umkm/app/modules/supplier/supplier_model.dart';
import '../controllers/supplier_controller.dart';

class SupplierView extends GetView<SupplierController> {
  const SupplierView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Halaman ini tidak perlu Scaffold jika sudah menjadi bagian dari RootView
    // Tapi jika ini halaman terpisah, gunakan Scaffold
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildFilterChips(),
          const Divider(height: 1, color: Color(0xFFEEEEEE)),
          // Daftar supplier yang bisa di-scroll
          Expanded(
            child: Obx(
              () => ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.filteredSuppliers.length,
                itemBuilder: (context, index) {
                  final supplier = controller.filteredSuppliers[index];
                  return _buildSupplierItemCard(supplier);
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
    // Sesuai gambar, AppBar memiliki tombol Close (X)
    // Ini mengindikasikan halaman ini mungkin dibuka sebagai modal
    // Jika ini adalah bagian dari Tab, Anda mungkin ingin menghapus 'leading'

    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      title: const Text(
        'Supplier',
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
      ),
    );
  }

  // WIDGET UNTUK SEARCH BAR
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        decoration: InputDecoration(
          hintText: "Cari supplier...",
          prefixIcon: Icon(Icons.search, color: Colors.grey[500]),
          suffixIcon: Icon(Icons.filter_list, color: Colors.grey[500]),
          filled: true,
          fillColor: const Color(0xFFF7F7F7), // Latar belakang abu
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey[300]!),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey[300]!),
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

  // WIDGET TEMPLATE UNTUK SATU ITEM SUPPLIER
  Widget _buildSupplierItemCard(Supplier supplier) {
    const Color primaryColor = Color(0xFF4A43EC);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 1,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Ikon
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: primaryColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.storefront_outlined,
                    color: primaryColor,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 12),
                // Info Supplier
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            supplier.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          if (supplier.isVerified)
                            const Padding(
                              padding: EdgeInsets.only(left: 4.0),
                              child: Icon(
                                Icons.check_circle,
                                color: Colors.green,
                                size: 16,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        supplier.category,
                        style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      ),
                      const SizedBox(height: 6),
                      // Info Baris (Lokasi, Rating, Jarak)
                      Row(
                        children: [
                          _buildInfoRow(Icons.location_on, supplier.location),
                          _buildInfoRow(
                            Icons.star,
                            supplier.rating.toString(),
                            isRating: true,
                          ),
                          _buildInfoRow(null, supplier.distance),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              "${supplier.productCount} produk tersedia",
              style: TextStyle(
                color: Colors.grey[700],
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),
            // Tombol
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: () => controller.goToSupplierProducts(supplier),
                    child: const Text("Lihat Produk"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 1,
                  child: OutlinedButton(
                    onPressed: () {},
                    child: const Icon(Icons.chat_bubble_outline),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.grey[700],
                      side: BorderSide(color: Colors.grey[300]!),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 1,
                  child: OutlinedButton(
                    onPressed: () {},
                    child: const Icon(Icons.favorite_border),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.grey[700],
                      side: BorderSide(color: Colors.grey[300]!),
                      padding: const EdgeInsets.symmetric(vertical: 12),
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

  // Helper widget untuk info baris (lokasi, rating, jarak)
  Widget _buildInfoRow(IconData? icon, String text, {bool isRating = false}) {
    return Padding(
      padding: const EdgeInsets.only(right: 12.0),
      child: Row(
        children: [
          if (icon != null)
            Icon(
              icon,
              size: 14,
              color: isRating ? Colors.orange : Colors.grey[600],
            ),
          if (icon != null) const SizedBox(width: 4),
          Text(text, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
        ],
      ),
    );
  }
}

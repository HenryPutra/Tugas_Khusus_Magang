import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/analytics_controller.dart';

class AnalyticsView extends GetView<AnalyticsController> {
  const AnalyticsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPeriodFilter(),
            const SizedBox(height: 16),
            _buildSummaryGrid(),
            const SizedBox(height: 16),
            _buildSection(
              title: "Tren Pengeluaran Bulanan",
              child: _buildChartPlaceholder(),
            ),
            const SizedBox(height: 16),
            _buildSection(title: "Top 3 Supplier", child: _buildTopSuppliers()),
            const SizedBox(height: 16),
            _buildSection(
              title: "Distribusi Kategori Pembelian",
              child: _buildDistribution(),
            ),
            const SizedBox(height: 16),
            _buildSection(
              title: "Export Laporan",
              child: _buildExportButtons(),
            ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0.5,

      title: const Text(
        'Analytics',
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildPeriodFilter() {
    const Color primaryColor = Color(0xFF4A43EC);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.calendar_today_outlined,
              color: Colors.grey[700],
              size: 18,
            ),
            const SizedBox(width: 8),
            Text(
              "Periode",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 36,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.periodFilters.length,
            itemBuilder: (context, index) {
              return Obx(() {
                final isSelected =
                    controller.selectedPeriodIndex.value == index;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(controller.periodFilters[index]),
                    selected: isSelected,
                    onSelected: (selected) {
                      controller.changePeriod(index);
                    },
                    backgroundColor: Colors.white,
                    selectedColor: const Color(0xFFE0E7FF),
                    labelStyle: TextStyle(
                      color: isSelected ? primaryColor : Colors.black,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: BorderSide(
                        color: isSelected ? primaryColor : Colors.grey[300]!,
                      ),
                    ),
                  ),
                );
              });
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.6,
      children: [
        _buildSummaryCard(
          Icons.trending_up,
          Colors.blue,
          "Total Pengeluaran",
          "Rp 8.750.000",
          Icons.arrow_downward,
          Colors.red,
          "12% dari bulan lalu",
        ),
        _buildSummaryCard(
          Icons.shopping_cart,
          Colors.purple,
          "Rata-rata Pesanan",
          "Rp 456.000",
          Icons.arrow_downward,
          Colors.red,
          "5% dari bulan lalu",
        ),
        _buildSummaryCard(
          Icons.people,
          Colors.green,
          "Supplier Aktif",
          "24",
          Icons.arrow_upward,
          Colors.green,
          "2 supplier baru",
        ),
        _buildSummaryCard(
          Icons.inventory_2,
          Colors.orange,
          "Total Produk",
          "156",
          Icons.arrow_upward,
          Colors.green,
          "8 produk ditambah",
        ),
      ],
    );
  }

  Widget _buildSummaryCard(
    IconData icon,
    Color iconColor,
    String title,
    String value,
    IconData changeIcon,
    Color changeColor,
    String changeText,
  ) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
                Icon(icon, color: iconColor, size: 20),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Spacer(),
            Row(
              children: [
                Icon(changeIcon, color: changeColor, size: 14),
                const SizedBox(width: 4),
                Text(
                  changeText,
                  style: TextStyle(
                    color: changeColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        child,
      ],
    );
  }

  Widget _buildChartPlaceholder() {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          height: 150,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(
              controller.days.length,
              (index) => _buildBar(
                controller.days[index],
                controller.monthlyTrend[index],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBar(String day, double fraction) {
    const Color primaryColor = Color(0xFF4A43EC);
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          height: 120 * fraction,
          width: 20,
          decoration: BoxDecoration(
            color: primaryColor,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(height: 8),
        Text(day, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
      ],
    );
  }

  Widget _buildTopSuppliers() {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          _buildSupplierRow(
            "1",
            Colors.orange[400]!,
            "Toko Kain Merdeka",
            "Kain & Tekstil",
            "4.8",
            "245 produk",
          ),
          const Divider(height: 1, indent: 16, endIndent: 16),
          _buildSupplierRow(
            "2",
            Colors.grey[400]!,
            "CV Manik Indah",
            "Aksesoris & Manik",
            "4.6",
            "156 produk",
          ),
          const Divider(height: 1, indent: 16, endIndent: 16),
          _buildSupplierRow(
            "3",
            Colors.brown[400]!,
            "Supplier Kulit Jaya",
            "Leather",
            "4.9",
            "69 produk",
          ),
        ],
      ),
    );
  }

  Widget _buildSupplierRow(
    String rank,
    Color rankColor,
    String name,
    String category,
    String rating,
    String productCount,
  ) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 12,
            backgroundColor: rankColor,
            child: Text(
              rank,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                Text(
                  category,
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.orange, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    rating,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              Text(
                productCount,
                style: TextStyle(color: Colors.grey[600], fontSize: 13),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDistribution() {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildDistributionRow(Colors.blue, "Kain & Tekstil", "40%"),
            _buildDistributionRow(Colors.purple, "Aksesoris", "25%"),
            _buildDistributionRow(Colors.orange, "Leather", "20%"),
            _buildDistributionRow(Colors.green, "Benang", "10%"),
            _buildDistributionRow(Colors.red, "Tools & Equipment", "5%"),
          ],
        ),
      ),
    );
  }

  Widget _buildDistributionRow(
    Color color,
    String category,
    String percentage,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              category,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ),
          Text(
            percentage,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildExportButtons() {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(
                  Icons.file_download_outlined,
                  color: Colors.green,
                ),
                label: const Text(
                  "Export Excel",
                  style: TextStyle(color: Colors.black),
                ),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.grey[300]!),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(
                  Icons.file_download_outlined,
                  color: Colors.red,
                ),
                label: const Text(
                  "Export PDF",
                  style: TextStyle(color: Colors.black),
                ),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.grey[300]!),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

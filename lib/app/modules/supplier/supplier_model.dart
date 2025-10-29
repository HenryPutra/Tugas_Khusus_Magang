// lib/app/modules/supplier/supplier_model.dart

class Supplier {
  final String id;
  final String name;
  final String category;
  final String location;
  final double rating;
  final String distance;
  final int productCount;
  final bool isVerified;

  Supplier({
    required this.id,
    required this.name,
    required this.category,
    required this.location,
    required this.rating,
    required this.distance,
    required this.productCount,
    this.isVerified = false,
  });
}

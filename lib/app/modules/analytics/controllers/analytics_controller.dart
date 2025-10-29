import 'package:get/get.dart';

class AnalyticsController extends GetxController {
  var selectedPeriodIndex = 1.obs;

  final List<String> periodFilters = [
    "7 Hari",
    "30 Hari",
    "3 Bulan",
    "6 Bulan",
    "1 Tahun",
  ];

  void changePeriod(int index) {
    selectedPeriodIndex.value = index;
  }

  final List<double> monthlyTrend = [0.4, 0.3, 0.35, 0.5, 0.45, 0.7, 0.6];
  final List<String> days = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];
}

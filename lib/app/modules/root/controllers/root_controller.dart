import 'package:get/get.dart';

class RootController extends GetxController {
  // .obs membuat variabel ini reaktif
  var selectedIndex = 0.obs;

  void changeIndex(int index) {
    selectedIndex.value = index;
  }
}

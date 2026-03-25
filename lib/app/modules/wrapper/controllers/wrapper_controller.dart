import 'package:get/get.dart';

class WrapperController extends GetxController {
  /// 0 Explore, 1 Home (dashboard), 2 Orders, 3 Messages
  final currentIndex = 1.obs;

  void setIndex(int index) {
    if (index < 0 || index > 3) return;
    currentIndex.value = index;
  }
}

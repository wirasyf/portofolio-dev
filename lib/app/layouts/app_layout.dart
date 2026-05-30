import 'package:get/get.dart';

class AppLayoutController extends GetxController {
  final RxBool isMenuOpen = false.obs;

  void toggleMenu() {
    isMenuOpen.value = !isMenuOpen.value;
  }

  void closeMenu() {
    isMenuOpen.value = false;
  }
}
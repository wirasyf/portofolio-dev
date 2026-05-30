import 'package:finsight_app/app/constant/app_color.dart';
import 'package:finsight_app/app/layouts/app_layout.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'navbar_item.dart'; // Sesuaikan path ini

class BaseLayout extends StatelessWidget {
  final Widget child;

  const BaseLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final layoutCtrl = Get.put(AppLayoutController());

    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final paddingTop = MediaQuery.of(context).padding.top;
    final toolbarHeight = kToolbarHeight;
    final menuBackgroundColor = AppColor.primaryYellow;

    return Scaffold(
      backgroundColor: AppColor.primaryWhite,
      body: Stack(
        children: [
          Positioned.fill(
            top: toolbarHeight + paddingTop,
            child: child,
          ),

          Obx(() => Positioned(
            top: 20,
            left: 0,
            right: 0,
            height: toolbarHeight + paddingTop,
            child: Container(
              decoration: BoxDecoration(
                color: AppColor.primaryWhite,
                boxShadow: layoutCtrl.isMenuOpen.value
                    ? []
                    : [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 2,
                          offset: const Offset(0, 1),
                        )
                      ],
              ),
            ),
          )),

          Obx(() => AnimatedPositioned(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOutCubic,
            top: layoutCtrl.isMenuOpen.value ? 0 : -screenHeight,
            left: 0,
            right: 0,
            height: screenHeight,
            child: Container(
              color: menuBackgroundColor,
              child: SafeArea(
                child: NavbarItem(
                  screenWidth: screenWidth,
                  onToggleMenu: layoutCtrl.toggleMenu,
                ),
              ),
            ),
          )),

          Positioned(
            top: 20,
            left: 0,
            right: 0,
            child: SafeArea(
              child: SizedBox(
                height: toolbarHeight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Logo
                      Image.asset(
                        'assets/img/logo.png',
                        height: 40,
                        fit: BoxFit.contain,
                      ),
                      
                      // Hamburger Menu
                      Obx(() => IconButton(
                        icon: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: Icon(
                            layoutCtrl.isMenuOpen.value ? Icons.close : Icons.menu,
                            key: ValueKey(layoutCtrl.isMenuOpen.value),
                            size: 30,
                            color: AppColor.primaryBlack,
                          ),
                        ),
                        onPressed: layoutCtrl.toggleMenu,
                      )),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
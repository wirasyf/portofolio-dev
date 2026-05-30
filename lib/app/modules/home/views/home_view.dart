import 'package:finsight_app/app/constant/app_color.dart';
import 'package:flutter/material.dart';
import '../../../widgets/base_layout.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final paddingTop = MediaQuery.of(context).padding.top;
    final toolbarHeight = kToolbarHeight;

    // Bungkus dengan BaseLayout
    return BaseLayout(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: screenHeight - (toolbarHeight + paddingTop),
              width: double.infinity,
              alignment: Alignment.center,
              child: const Text(
                'Home Content',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: AppColor.primaryBlack,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
import 'package:finsight_app/app/constant/app_color.dart';
import 'package:finsight_app/app/widgets/button/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../widgets/navigation/base_layout.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final paddingTop = MediaQuery.of(context).padding.top;
    final toolbarHeight = kToolbarHeight;

    return BaseLayout(
      child: SingleChildScrollView(
        child: Container(
          // Minimal tinggi agar selalu memenuhi layar
          height: screenHeight - (toolbarHeight + paddingTop),
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
          child: Stack(
            alignment: Alignment.center,
            children:[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 80),
                child: Wrap(
                  alignment: WrapAlignment.spaceAround,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  runSpacing: 60,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Title
                            Text(
                              'Flutter Developer &\nWeb Developer',
                              style: TextStyle(
                                fontSize: 56,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                                color: AppColor.primaryBlack,
                                fontFamily: GoogleFonts.caveat().fontFamily,
                              ),
                            ),
                            const SizedBox(height: 30),
                        
                            // Subtitle & Bullets
                            Text(
                              "Hi, I'm Wira Syaifullah Yusuf\n"
                              "  - a passionate mobile developer\n"
                              "  - a creative problem solver\n"
                              "  - an enthusiastic learner",
                              style: TextStyle(
                                fontSize: 18,
                                height: 1.6,
                                fontWeight: FontWeight.w500,
                                fontFamily: GoogleFonts.caveat().fontFamily,
                              ),
                            ),
                            const SizedBox(height: 40),
                        
                            // Button
                            CustomButton(text: 'See My Work  →', onTap: () {}),
                        
                            const SizedBox(height: 60),
                        
                            // Social Links
                            const Row(
                              children: [
                                SosialLink(text: 'Github'),
                                Text(
                                  '   /   ',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                SosialLink(text: 'LinkedIn'),
                                Text(
                                  '   /   ',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                SosialLink(text: 'Discord'),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

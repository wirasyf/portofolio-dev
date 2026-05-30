import 'package:finsight_app/app/widgets/navigation/hover_navbar.dart';
import 'package:finsight_app/app/widgets/navigation/transition.dart';
import 'package:flutter/material.dart';

class NavbarItem extends StatelessWidget {
  final double screenWidth;
  final VoidCallback onToggleMenu;

  const NavbarItem({
    super.key,
    required this.screenWidth,
    required this.onToggleMenu,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(left: screenWidth * 0.15),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 120),
            HoverMenuItem(
              number: '01',
              title: 'Home',
              onTap: () {
                onToggleMenu();
                PageTransition.toNamed('/home');
              },
            ),
            const SizedBox(height: 30),
            HoverMenuItem(
              number: '02',
              title: 'My Projects',
              onTap: () {
                onToggleMenu();
                PageTransition.toNamed('/project');
              },
            ),
            const SizedBox(height: 30),
            HoverMenuItem(
              number: '03',
              title: 'My Experience',
              onTap: () {
                onToggleMenu();
                PageTransition.toNamed('/experience');
              },
            ),
            const SizedBox(height: 30),
            HoverMenuItem(
              number: '04',
              title: 'Certificates',
              onTap: () {
                onToggleMenu();
                PageTransition.toNamed('/certificate');
              },
            ),
            const SizedBox(height: 30),
            HoverMenuItem(
              number: '05',
              title: 'About',
              onTap: () {
                onToggleMenu();
                PageTransition.toNamed('/about');
              },
            ),
            const SizedBox(height: 30),
            HoverMenuItem(
              number: '06',
              title: 'Contact Me',
              onTap: () {
                onToggleMenu();
                PageTransition.toNamed('/contact');
              },
            ),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }
}

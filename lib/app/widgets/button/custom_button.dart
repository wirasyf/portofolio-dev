import 'package:finsight_app/app/constant/app_color.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomButton extends StatefulWidget {
  final String text;
  final VoidCallback onTap;

  const CustomButton({
    super.key, 
    required this.text, 
    required this.onTap,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true), 
      onTapUp: (_) {
        setState(() => _isPressed = false); 
        widget.onTap(); 
      },
      onTapCancel: () => setState(() => _isPressed = false), 
      
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: 5,
            left: -5,
            right: 5, 
            bottom: -5,
            child: Container(
              color: AppColor.primaryBlack, 
            ),
          ),
          
          AnimatedContainer(
            duration: const Duration(milliseconds: 100), 
            curve: Curves.easeInOut,
            
            transform: Matrix4.translationValues(
              _isPressed ? -5.0 : 0.0, 
              _isPressed ? 5.0 : 0.0, 
              0.0,
            ),
            
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            decoration: BoxDecoration(
              border: Border.all(color: AppColor.primaryBlack, width: 1.5),
              color: AppColor.primaryYellow, 
            ),
            child: Text(
              widget.text,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                fontFamily: GoogleFonts.shadowsIntoLight().fontFamily,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SosialLink extends StatelessWidget {
  const SosialLink({
    super.key,
    required this.text,
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          fontFamily: GoogleFonts.firaCode().fontFamily,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HoverMenuItem extends StatefulWidget {
  final String number;
  final String title;
  final VoidCallback onTap;

  const HoverMenuItem({
    super.key,
    required this.number,
    required this.title,
    required this.onTap,
  });

  @override
  State<HoverMenuItem> createState() => HoverMenuItemState();
}

class HoverMenuItemState extends State<HoverMenuItem> {
  bool isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) {
        setState(() {
          isHovering = true;
        });
      },
      onExit: (_) {
        setState(() {
          isHovering = false;
        });
      },
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedScale(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          scale: isHovering ? 1.05 : 1.0,
          alignment: Alignment.centerLeft,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center, 
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOut,
                width: isHovering ? 60.0 : 0.0, 
                height: 3.0,
                margin: EdgeInsets.only(
                  right: isHovering ? 16.0 : 0.0, 
                ),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(10), 
                ),
              ),

              Text(
                widget.number,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isHovering ? Colors.black : Colors.black54,
                  fontFamily: GoogleFonts.caveat().fontFamily,
                ),
              ),
              const SizedBox(width: 20),

              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.w800,
                  color: isHovering ? Colors.black : Colors.black54,
                  fontFamily: GoogleFonts.balsamiqSans().fontFamily,
                ),
                child: Text(widget.title),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
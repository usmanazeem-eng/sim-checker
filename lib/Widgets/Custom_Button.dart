import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final String fontFamily;

  const CustomButton({
    super.key,
    required this.text,
    required this.onTap,
    this.fontFamily = "Poppins",
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 290,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(

          backgroundColor: Colors.white.withOpacity(0.22),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          shadowColor: Colors.black54,
          elevation: 8,
        ),

        onPressed: onTap,

        child: Text(
          text,
          style: TextStyle(
            fontFamily: fontFamily,
            fontSize: 18,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

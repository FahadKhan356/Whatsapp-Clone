import 'package:flutter/material.dart';
import 'package:whatsapp_clone_responsive/widgets/colors_.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double? fontsize;
  CustomButton(
      {super.key, required this.text, required this.onPressed, this.fontsize});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: tabColor,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: fontsize ?? 23.0, color: Colors.black),
      ),
    );
  }
}

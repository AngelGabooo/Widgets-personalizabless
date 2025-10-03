import 'package:flutter/material.dart';
import '../atoms/custom_text.dart';

class ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color buttonColor;
  final VoidCallback onPressed;

  const ActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.buttonColor = Colors.green,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor,
        foregroundColor: Colors.white,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon),
          const SizedBox(width: 8),
          CustomText(
            text: label,
            color: Colors.white,
            isBold: true,
          ),
        ],
      ),
    );
  }
}
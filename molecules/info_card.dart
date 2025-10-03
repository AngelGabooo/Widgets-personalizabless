import 'package:flutter/material.dart';
import '../atoms/custom_text.dart';

class InfoCard extends StatelessWidget {
  final String title;
  final String description;
  final Color cardColor;

  const InfoCard({
    super.key,
    required this.title,
    required this.description,
    this.cardColor = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor.withOpacity(0.1),
        border: Border.all(color: cardColor),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: title,
            color: cardColor,
            isBold: true,
            fontSize: 18,
          ),
          const SizedBox(height: 8),
          CustomText(
            text: description,
            color: Colors.grey[700]!,
            fontSize: 14,
          ),
        ],
      ),
    );
  }
}
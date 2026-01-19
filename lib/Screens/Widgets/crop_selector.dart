import 'package:disase_detection/Localization/app_strings.dart';
import 'package:flutter/material.dart';

class CropSelector extends StatelessWidget {
  const CropSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.selectCrop(context),
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 80,
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                CropChip(label: 'Cotton'),
                CropChip(label: 'Soybean'),
                CropChip(label: 'Sugarcane'),
                CropChip(label: 'Tur'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class CropChip extends StatelessWidget {
  final String label;

  const CropChip({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 75, // 🔴 FIXED WIDTH (KEY LINE)
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.green),
      ),
      child: Center(
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}

import 'package:disase_detection/Localization/app_strings.dart';
import 'package:flutter/material.dart';

class SensorStatusRow extends StatelessWidget {
  const SensorStatusRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SensorCard(
          label: AppStrings.temperature(context),
          value: '32°C',
          color: Colors.green,
          icon: Icons.thermostat,
        ),
        SensorCard(
          label: AppStrings.humidity(context),
          value: '40%',
          color: Colors.orange,
          icon: Icons.water_drop,
        ),
        SensorCard(
          label: AppStrings.soil(context),
          value: 'Dry',
          color: Colors.red,
          icon: Icons.grass,
        ),
      ],
    );
  }
}

class SensorCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;

  const SensorCard({
    super.key,
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 6),
            Text(label, style: const TextStyle(fontSize: 12)),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(fontWeight: FontWeight.bold, color: color),
            ),
          ],
        ),
      ),
    );
  }
}

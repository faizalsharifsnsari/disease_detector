import 'package:disase_detection/Localization/app_strings.dart';
import 'package:flutter/material.dart';

class LastResultCard extends StatelessWidget {
  const LastResultCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.lastScanResult(context),
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Leaf Blight',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Severity: Medium',
                    style: TextStyle(color: Colors.orange),
                  ),
                ],
              ),
              TextButton(
                onPressed: () {
                  // TODO: Navigate to treatment page
                },
                child: const Text('View Treatment'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

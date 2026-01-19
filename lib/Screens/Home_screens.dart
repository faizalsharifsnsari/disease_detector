import 'package:disase_detection/Localization/app_strings.dart';
import 'package:disase_detection/Screens/Widgets/Sensor_status_raw.dart';
import 'package:disase_detection/Screens/widgets/crop_selector.dart';
import 'package:disase_detection/Screens/widgets/last_result_card.dart';
import 'package:disase_detection/Screens/widgets/scan_leaf_button.dart';
import 'package:disase_detection/main.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F2),
      appBar: AppBar(
        backgroundColor: Colors.green.shade700,
        title: Text(
          AppStrings.appTitle(context),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          PopupMenuButton<Locale>(
            icon: const Icon(Icons.language, color: Colors.white),
            onSelected: (locale) {
              MyApp.setLocale(context, locale);
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: Locale('en'), child: Text('English')),
              PopupMenuItem(value: Locale('hi'), child: Text('हिंदी')),
              PopupMenuItem(value: Locale('mr'), child: Text('मराठी')),
              PopupMenuItem(
                value: Locale.fromSubtags(
                  languageCode: 'hi',
                  scriptCode: 'LATN',
                ),
                child: Text('Hindi (English Letters)'),
              ),
            ],
          ),
        ],
      ),

      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SensorStatusRow(),
            SizedBox(height: 24),
            CropSelector(),
            SizedBox(height: 32),
            ScanLeafButton(),
            SizedBox(height: 32),
            LastResultCard(),
          ],
        ),
      ),
    );
  }
}

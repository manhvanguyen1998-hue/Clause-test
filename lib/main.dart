import 'package:flutter/material.dart';
import 'theme/ad_theme.dart';
import 'components_preview.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AdTheme(
      data: AdThemeData.defaultTheme(),
      child: MaterialApp(
        title: 'Ant Design Flutter Preview',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF1677FF),
            brightness: Brightness.light,
          ),
        ),
        home: const ComponentsPreview(),
      ),
    );
  }
}


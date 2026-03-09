import 'package:e_commerce_app/screen/home_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MiniCatalogApp());
}

final ValueNotifier<ThemeMode> themeNotifier =
    ValueNotifier(ThemeMode.light);

class MiniCatalogApp extends StatelessWidget {
  const MiniCatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, ThemeMode currentMode, __) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Product Catalog',
          theme: ThemeData.light(useMaterial3: true),
          darkTheme: ThemeData.dark(useMaterial3: true),
          themeMode: currentMode,
          home: HomePage(),
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'data/sample_products.dart';
import 'pages/catalog_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  static const Color _seedColor = Colors.indigo;

  void _toggleTheme(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    setState(() {
      if (_themeMode == ThemeMode.system) {
        _themeMode =
            brightness == Brightness.dark ? ThemeMode.light : ThemeMode.dark;
      } else {
        _themeMode =
            _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product Catalog',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seedColor,
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seedColor,
          brightness: Brightness.dark,
        ),
      ),
      home: Builder(
        builder: (innerContext) {
          final isDark = Theme.of(innerContext).brightness == Brightness.dark;
          return CatalogPage(
            items: sampleProducts,
            isDarkMode: isDark,
            onToggleTheme: () => _toggleTheme(innerContext),
          );
        },
      ),
    );
  }
}
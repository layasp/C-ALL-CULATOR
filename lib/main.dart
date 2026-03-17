import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'uicomponents/loading_tortoise.dart';

void main() {
  runApp(const MultiCalcApp());
}

class MultiCalcApp extends StatelessWidget {
  const MultiCalcApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Swiss Army Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
      ),
      // The app starts at the Initializer widget
      home: const AppInitializer(),
    );
  }
}

class AppInitializer extends StatefulWidget {
  const AppInitializer({super.key});

  @override
  State<AppInitializer> createState() => _AppInitializerState();
}

class _AppInitializerState extends State<AppInitializer> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _simulateLoading();
  }

  // This simulates the app "booting up" or checking local storage
  void _simulateLoading() async {
    await Future.delayed(const Duration(seconds: 3)); // 3 seconds of spinning tortoise
    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // If loading, show the tortoise. Otherwise, show the Home Page.
    return _isLoading ? const LoadingTortoise() : const HomePage();
  }
}
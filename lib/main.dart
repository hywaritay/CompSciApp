import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'core/routes/app_routes.dart';
import 'core/routes/on_generate_route.dart';
import 'core/themes/app_themes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CSIT',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.defaultTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,
      onGenerateRoute: RouteGenerator.onGenerate,
      initialRoute: AppRoutes.splash,
      builder: (context, child) {
        return ThemeUpdater(
          themeMode: _themeMode,
          toggleTheme: toggleTheme,
          child: child!,
        );
      },
    );
  }
}

class ThemeUpdater extends InheritedWidget {
  final ThemeMode themeMode;
  final VoidCallback toggleTheme;

  const ThemeUpdater({
    super.key,
    required this.themeMode,
    required this.toggleTheme,
    required super.child,
  });

  static ThemeUpdater of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<ThemeUpdater>()!;
  }

  @override
  bool updateShouldNotify(ThemeUpdater oldWidget) {
    return themeMode != oldWidget.themeMode;
  }
}

extension ThemeContextExtension on BuildContext {
  void switchTheme() {
    ThemeUpdater.of(this).toggleTheme();
  }

  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
}

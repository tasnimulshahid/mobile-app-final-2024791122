import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';
void main() => runApp(const RecipeExploraApp());
class RecipeExploraApp extends StatelessWidget {
  const RecipeExploraApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(title: 'RecipeExplora', debugShowCheckedModeBanner: false, theme: AppTheme.lightTheme, home: const SplashScreen());
}

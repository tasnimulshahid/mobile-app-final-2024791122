import 'package:flutter/material.dart';
import 'main_screen.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() { super.initState(); start(); }
  Future<void> start() async {
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainScreen()));
  }
  @override
  Widget build(BuildContext context) => const Scaffold(backgroundColor: Color(0xFF1B4332), body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.restaurant_menu, color: Colors.white, size: 70), SizedBox(height: 20), Text('RecipeExplora', style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold)), Text('A taste of home', style: TextStyle(color: Colors.white70))])));
}

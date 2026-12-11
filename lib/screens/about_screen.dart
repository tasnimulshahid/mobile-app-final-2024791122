import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF1B4332),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(children: [
              ClipOval(child: Image.asset('assets/images/profile.jpg',
                width: 100, height: 100, fit: BoxFit.cover,
                errorBuilder: (_, error, stack) => const CircleAvatar(
                  radius: 50, child: Icon(Icons.person, size: 50)))),
              const SizedBox(height: 16),
              const Text('Tasnimul Ahasan Shahid', textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold)),
              const Text('Student Developer', style: TextStyle(color: Colors.white70)),
            ]),
          ),
          const SizedBox(height: 20),
          const Card(elevation: 0, color: Colors.white, child: Column(children: [
            ListTile(leading: Icon(Icons.badge_outlined), title: Text('2024791122'), subtitle: Text('Student ID')),
            Divider(height: 1),
            ListTile(leading: Icon(Icons.school_outlined), title: Text('Global IT Engineering'), subtitle: Text('Department')),
            Divider(height: 1),
            ListTile(leading: Icon(Icons.location_city), title: Text('Kyungsung University'), subtitle: Text('University')),
          ])),
          const SizedBox(height: 20),
          const Center(child: Text('RecipeExplora  •  v1.0.0')),
        ],
      ),
    );
  }
}


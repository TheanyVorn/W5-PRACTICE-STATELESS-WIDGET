import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('My hobbies')),
        backgroundColor: Colors.grey[300],
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _HobbyCard(
                icon: Icons.travel_explore,
                label: 'Travelling',
                color: const Color(0xFFA2D2FF),
              ),
              const SizedBox(height: 10),
              _HobbyCard(
                icon: Icons.skateboarding,
                label: 'Skating',
                color: const Color(0xFFFFB6C1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HobbyCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _HobbyCard({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Icon(icon, color: Colors.white, size: 30),
          ),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

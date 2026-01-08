import 'package:flutter/material.dart';

class CoachingScreen extends StatelessWidget {
  const CoachingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tips = [
      {
        "title": "Use 'I' Statements",
        "description": "Instead of 'You never listen', try 'I feel unheard when...'",
      },
      {
        "title": "Take a Timeout",
        "description": "When emotions run high, pause for 20 minutes",
      },
      {
        "title": "Validate First",
        "description": "Acknowledge their feelings before presenting yours",
      },
      {
        "title": "Avoid Absolutes",
        "description": "Words like 'always' and 'never' escalate conflicts",
      },
      {
        "title": "Focus on the Issue",
        "description": "Avoid bringing up past arguments or unrelated topics",
      },
      {
        "title": "Listen Actively",
        "description": "Repeat back what you heard to show understanding",
      },
      {
        "title": "Choose the Right Time",
        "description": "Don't start difficult conversations when tired or stressed",
      },
      {
        "title": "Seek to Understand",
        "description": "Ask questions instead of making assumptions",
      },
    ];
    
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0F),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("AI Coaching", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: tips.length,
        itemBuilder: (context, index) {
          final tip = tips[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF8B5CF6).withOpacity(0.1 + (index * 0.02)),
                  const Color(0xFF6D28D9).withOpacity(0.05 + (index * 0.01)),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tip["title"]!,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(height: 8),
                Text(
                  tip["description"]!,
                  style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

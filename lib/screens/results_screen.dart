import 'package:flutter/material.dart';
import 'package:whos_right/widgets/common_widgets.dart';
import 'package:whos_right/models/data.dart';

class ResultsScreen extends StatelessWidget {
  final AnalysisResult result;

  const ResultsScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final bool isYou = result.winner == "You";

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Text("Analysis Results", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  const Icon(Icons.share, color: Colors.white),
                ],
              ),
              const SizedBox(height: 20),
              
              // Winner Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isYou 
                      ? [const Color(0xFF10B981).withOpacity(0.2), const Color(0xFF059669).withOpacity(0.2)]
                      : [const Color(0xFFEF4444).withOpacity(0.2), const Color(0xFFB91C1C).withOpacity(0.2)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: isYou ? const Color(0xFF10B981) : const Color(0xFFEF4444),
                    width: 1,
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isYou ? Icons.emoji_events : Icons.warning_amber_rounded,
                        size: 40,
                        color: isYou ? const Color(0xFF34D399) : const Color(0xFFF87171),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      isYou ? "You are Right" : "They are Right",
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Confidence: ${result.confidence}%",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Summary
              Text("Summary", style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              GlassContainer(
                child: Text(
                  result.summary,
                  style: const TextStyle(color: Colors.white, height: 1.5),
                ),
              ),
              
              const SizedBox(height: 24),
               
              // Key Points
              Text("Key Points", style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              ...result.keyPoints.map((point) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    const Icon(Icons.check, size: 16, color: Colors.greenAccent),
                    const SizedBox(width: 12),
                    Expanded(child: Text(point, style: const TextStyle(color: Colors.white))),
                  ],
                ),
              )),
               
              const SizedBox(height: 24),

              // Toxicity
              Text("Toxicity Analysis", style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              GlassContainer(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Toxicity Level", style: TextStyle(color: Colors.white)),
                        Text("${result.toxicity}%", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: result.toxicity / 100,
                        backgroundColor: Colors.white.withOpacity(0.1),
                        valueColor: AlwaysStoppedAnimation<Color>(
                          result.toxicity > 50 ? Colors.red : Colors.green,
                        ),
                        minHeight: 8,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

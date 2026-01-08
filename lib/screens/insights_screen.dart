import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:whos_right/providers/app_state.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0F),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Insights", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Consumer<AppState>(
        builder: (context, appState, _) {
          final history = appState.history;
          
          // Calculate communication health based on average toxicity
          int avgToxicity = 50;
          int avgPetty = 3;
          if (history.isNotEmpty) {
            avgToxicity = (history.map((r) => r.toxicity).reduce((a, b) => a + b) / history.length).round();
            avgPetty = (history.map((r) => r.pettyLevel).reduce((a, b) => a + b) / history.length).round();
          }
          final communicationHealth = 100 - avgToxicity;
          
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Communication Health
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [const Color(0xFF10B981).withOpacity(0.2), const Color(0xFF059669).withOpacity(0.15)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF10B981).withOpacity(0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "COMMUNICATION HEALTH",
                      style: TextStyle(color: const Color(0xFF10B981), fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 1),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "$communicationHealth%",
                      style: const TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              
              // Stats Grid
              Row(
                children: [
                  Expanded(child: _buildStatCard("Total", "${appState.totalAnalyses}", Icons.analytics, const Color(0xFF8B5CF6))),
                  const SizedBox(width: 12),
                  Expanded(child: _buildStatCard("Win Rate", "${appState.winRate}%", Icons.emoji_events, const Color(0xFFFACC15))),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: _buildStatCard("Avg Toxicity", "$avgToxicity%", Icons.local_fire_department, const Color(0xFFF97316))),
                  const SizedBox(width: 12),
                  Expanded(child: _buildStatCard("Petty Level", "$avgPetty/5", Icons.sentiment_dissatisfied, const Color(0xFFEF4444))),
                ],
              ),
              const SizedBox(height: 24),
              
              // Insights
              Text("INSIGHTS", style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 1)),
              const SizedBox(height: 12),
              
              if (history.isEmpty)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    "Complete more analyses to unlock personalized insights about your communication patterns.",
                    style: TextStyle(color: Colors.white.withOpacity(0.6)),
                  ),
                )
              else ...[
                _buildInsightCard(
                  icon: Icons.lightbulb,
                  title: communicationHealth >= 70 ? "Good Communication" : "Room for Improvement",
                  subtitle: communicationHealth >= 70 
                      ? "Your arguments tend to be constructive and focused on solutions."
                      : "Consider taking breaks during heated discussions.",
                  color: const Color(0xFF8B5CF6),
                ),
                const SizedBox(height: 12),
                _buildInsightCard(
                  icon: Icons.trending_up,
                  title: "Keep Practicing",
                  subtitle: "Regular self-reflection leads to healthier conflict resolution.",
                  color: const Color(0xFF10B981),
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 12),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          Text(label, style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildInsightCard({required IconData icon, required String title, required String subtitle, required Color color}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(subtitle, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

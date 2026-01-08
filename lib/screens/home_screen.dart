import 'package:flutter/material.dart';
import 'package:whos_right/widgets/common_widgets.dart';
import 'package:whos_right/screens/analysis_flow.dart';
import 'package:whos_right/screens/settings_screen.dart';
import 'package:whos_right/screens/practice_screen.dart';
import 'package:whos_right/screens/viral_screen.dart';
import 'package:whos_right/models/data.dart';

class HomeScreen extends StatelessWidget {
  final bool isPremium;
  final int freeAnalysesLeft;
  final VoidCallback onUpgrade;
  final VoidCallback onUseAnalysis;

  const HomeScreen({
    super.key,
    required this.isPremium,
    required this.freeAnalysesLeft,
    required this.onUpgrade,
    required this.onUseAnalysis,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF8B5CF6), Color(0xFFD946EF)],
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.gavel, color: Colors.white, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      "Who's Right",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  icon: Icon(Icons.settings, color: isDark ? Colors.white54 : Colors.black54),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const SettingsScreen()),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Premium Banner
            if (!isPremium)
              GestureDetector(
                onTap: onUpgrade,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isDark 
                          ? [const Color(0xFFFACC15).withOpacity(0.2), const Color(0xFFF97316).withOpacity(0.2)]
                          : [const Color(0xFFFACC15).withOpacity(0.4), const Color(0xFFF97316).withOpacity(0.4)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFFFACC15).withOpacity(isDark ? 0.3 : 0.6),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                            color:  Color(0xFFFACC15),
                            shape: BoxShape.circle
                        ),
                        child: const Icon(Icons.workspace_premium, color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Get Who's Right Pro",
                            style: TextStyle(
                              color: textColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 16
                            ),
                          ),
                          Text(
                            "$freeAnalysesLeft free analyses remaining",
                            style: TextStyle(
                              color: textColor.withOpacity(0.6),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Icon(Icons.chevron_right, color: textColor.withOpacity(0.5)),
                    ],
                  ),
                ),
              ),
            
            if (!isPremium) const SizedBox(height: 24),

            // Main Actions
            SizedBox(
              height: 320, // Increased from 240 to fix overflow
              child: Row(
                children: [
                  Expanded(
                    child: FeatureCard(
                      icon: Icons.mic,
                      title: "Analyze\nDispute",
                      subtitle: "Let AI be the judge",
                      baseColor: const Color(0xFF8B5CF6),
                      onTap: () {
                        if (!isPremium && freeAnalysesLeft <= 0) {
                          onUpgrade();
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AnalysisFlow(onComplete: onUseAnalysis),
                            ),
                          );
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      children: [
                        Expanded(
                          child: FeatureCard(
                            icon: Icons.psychology,
                            title: "Practice",
                            subtitle: "Test your EQ",
                            baseColor: const Color(0xFF10B981),
                            onTap: () {
                               Navigator.push(context, MaterialPageRoute(builder: (_) => 
                                 const PracticeScreen()
                               ));
                            },
                          ),
                        ),
                        const SizedBox(height: 16),
                        Expanded(
                          child: FeatureCard(
                            icon: Icons.whatshot,
                            title: "Viral",
                            subtitle: "Trending dramas",
                            baseColor: const Color(0xFFEF4444),
                            onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (_) => 
                                 const ViralScreen()
                               ));
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Trending Section
            Row(
              children: [
                const Icon(Icons.trending_up, color: Color(0xFFEF4444), size: 24),
                const SizedBox(width: 8),
                Text(
                  "Trending Now",
                  style: TextStyle(
                    color: textColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            ...aitaStories.take(3).map((story) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: GlassContainer(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      story.title,
                      style: TextStyle(
                        color: textColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.chat_bubble_outline, size: 14, color: textColor.withOpacity(0.5)),
                        const SizedBox(width: 4),
                        Text(
                          story.comments,
                          style: TextStyle(color: textColor.withOpacity(0.5), fontSize: 12),
                        ),
                         const SizedBox(width: 12),
                         Container(
                           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                           decoration: BoxDecoration(
                             color: Colors.green.withOpacity(0.1),
                             borderRadius: BorderRadius.circular(4),
                             border: Border.all(color: Colors.green.withOpacity(0.2))
                           ),
                           child: Text(
                             story.verdict,
                             style: const TextStyle(color: Colors.green, fontSize: 12, fontWeight: FontWeight.bold),
                           ),
                         ),
                      ],
                    ),
                  ],
                ),
              ),
            )).toList(),
          ],
        ),
      ),
    );
  }
}

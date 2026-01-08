import 'package:flutter/material.dart';
import 'package:whos_right/widgets/common_widgets.dart';
import 'package:whos_right/models/data.dart';

class PracticeScreen extends StatelessWidget {
  const PracticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Practice EQ", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: aitaStories.length,
        itemBuilder: (context, index) {
          final story = aitaStories[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _buildStoryCard(context, story),
          );
        },
      ),
    );
  }

  Widget _buildStoryCard(BuildContext context, Story story) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return GlassContainer(
      child: InkWell(
        onTap: () => _showStoryDetails(context, story),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    story.source,
                    style: const TextStyle(color: Colors.orange, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
                const Spacer(),
                const Icon(Icons.thumb_up, size: 14, color: Colors.grey),
                const SizedBox(width: 4),
                Text(story.likes, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              story.title,
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black87,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              story.preview,
              style: TextStyle(
                color: isDark ? Colors.white70 : Colors.black54,
                fontSize: 14,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                 Icon(Icons.chat_bubble_outline, size: 16, color: isDark ? Colors.white54 : Colors.black45),
                 const SizedBox(width: 6),
                 Text("Read details", style: TextStyle(color: isDark ? Colors.white54 : Colors.black45, fontSize: 12)),
                 const Spacer(),
                 const Icon(Icons.arrow_forward, size: 16, color: Colors.purpleAccent),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showStoryDetails(BuildContext context, Story story) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => _StoryDetailScreen(story: story)));
  }
}

class _StoryDetailScreen extends StatelessWidget {
  final Story story;

  const _StoryDetailScreen({required this.story});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;

    return Scaffold(
      appBar: AppBar(title: const Text("Analysis")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(story.title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: textColor)),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                story.fullStory,
                style: TextStyle(fontSize: 16, height: 1.6, color: textColor.withOpacity(0.9)),
              ),
            ),
            const SizedBox(height: 24),
            Text("Verdict", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: textColor.withOpacity(0.5))),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF10B981), Color(0xFF059669)]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Text(
                    story.verdict,
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Winner: ${story.winner}",
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text("Top Comment", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: textColor.withOpacity(0.5))),
            const SizedBox(height: 8),
            GlassContainer(
              child: Row(
                children: [
                  const Icon(Icons.format_quote, color: Colors.purpleAccent),
                  const SizedBox(width: 12),
                  Expanded(child: Text(story.topComment, style: TextStyle(color: textColor.withOpacity(0.8), fontStyle: FontStyle.italic))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

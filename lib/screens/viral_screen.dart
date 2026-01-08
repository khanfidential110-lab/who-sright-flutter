import 'package:flutter/material.dart';
import 'package:whos_right/widgets/common_widgets.dart';
import 'package:whos_right/models/data.dart';

class ViralScreen extends StatelessWidget {
  const ViralScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Viral Dramas", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: celebrityDramas.length,
        itemBuilder: (context, index) {
          final drama = celebrityDramas[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: _buildDramaCard(context, drama),
          );
        },
      ),
    );
  }

  Widget _buildDramaCard(BuildContext context, Drama drama) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return GestureDetector(
      onTap: () => _showDramaDetails(context, drama),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark 
               ? [const Color(0xFFEF4444).withOpacity(0.2), const Color(0xFF991B1B).withOpacity(0.2)]
               : [Colors.white, const Color(0xFFFFF1F2)],
          ),
          border: Border.all(
            color: const Color(0xFFEF4444).withOpacity(0.3),
            width: 1,
          ),
           boxShadow: isDark ? [] : [
            BoxShadow(
              color: Colors.red.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Image/Emoji Area
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 30),
              decoration: BoxDecoration(
                color: const Color(0xFFEF4444).withOpacity(0.1),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Center(
                child: Text(drama.image, style: const TextStyle(fontSize: 60)),
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          drama.show.toUpperCase(),
                          style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(drama.year, style: TextStyle(color: isDark ? Colors.white54 : Colors.black45, fontSize: 12)),
                      const Spacer(),
                      Icon(Icons.remove_red_eye, size: 14, color: isDark ? Colors.white54 : Colors.black45),
                      const SizedBox(width: 4),
                      Text(drama.views, style: TextStyle(color: isDark ? Colors.white54 : Colors.black45, fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    drama.title,
                    style: TextStyle(
                      color: isDark ? Colors.white : Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    drama.summary,
                    style: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      _buildMiniStat(Icons.smart_toy, "AI Verdict", drama.aiVerdict, Colors.purpleAccent),
                      const SizedBox(width: 16),
                      _buildMiniStat(Icons.warning, "toxicity", "${drama.toxicity}%", Colors.orange),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniStat(IconData icon, String label, String value, Color color) {
    return Row(
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
            Text(value, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: color)),
          ],
        ),
      ],
    );
  }

  void _showDramaDetails(BuildContext context, Drama drama) {
      // For simplicity in this quick fix, using a dialog or similar simple page
       Navigator.push(context, MaterialPageRoute(builder: (_) => Scaffold(
         appBar: AppBar(title: Text(drama.title)),
         body: ListView(
           padding: const EdgeInsets.all(20),
           children: [
             Text(drama.description, style: const TextStyle(fontSize: 16, height: 1.5)),
             const SizedBox(height: 20),
             const Text("Key Findings", style: TextStyle(fontWeight: FontWeight.bold)),
             ...drama.keyFindings.map((f) => ListTile(
               leading: const Icon(Icons.search, color: Colors.purple),
               title: Text(f),
             )),
           ],
         ),
       )));
  }
}

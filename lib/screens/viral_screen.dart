import 'package:flutter/material.dart';
import 'package:whos_right/models/data.dart';

class ViralScreen extends StatefulWidget {
  const ViralScreen({super.key});

  @override
  State<ViralScreen> createState() => _ViralScreenState();
}

class _ViralScreenState extends State<ViralScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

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
        title: const Text("Viral Drama", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Tab Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              height: 44,
              child: TabBar(
                controller: _tabController,
                isScrollable: true,
                indicator: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFF8B5CF6), Color(0xFF7C3AED)]),
                  borderRadius: BorderRadius.circular(22),
                ),
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white60,
                labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                dividerColor: Colors.transparent,
                tabs: [
                  Tab(child: Row(children: [const Text("🔥 "), const Text("Trending")])),
                  Tab(child: Row(children: [const Text("⚖️ "), const Text("AITA")])),
                  Tab(child: Row(children: [const Text("⭐ "), const Text("Celebrity")])),
                  Tab(child: Row(children: [const Text("📤 "), const Text("Submit")])),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          
          // Tab Views
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildTrendingTab(),
                _buildAitaTab(),
                _buildCelebrityTab(),
                _buildSubmitTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendingTab() {
    final trendingItems = [
      {"title": "Husband forgets anniversary for gaming tournament", "category": "Relationships", "time": "2h", "nta": 89, "yta": 11, "hot": true},
      {"title": "Bride uninvites sister for wearing white to engagement party", "category": "Wedding", "time": "4h", "nta": 94, "yta": 6, "hot": true},
      {"title": "Dad refuses to help with student loans after paying for siblings", "category": "Family", "time": "6h", "nta": 67, "yta": 33, "hot": false},
      {"title": "Roommate ate labeled meal prep - it was going to expire", "category": "Roommates", "time": "8h", "nta": 91, "yta": 9, "hot": true},
      {"title": "GF mad I fell asleep during her important reality TV finale", "category": "Relationships", "time": "12h", "nta": 45, "yta": 55, "hot": false},
    ];

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Row(children: [Text("🔥 ", style: TextStyle(fontSize: 18)), Text("Hot Right Now", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))]),
            Text("Updated 5m ago", style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 12)),
          ],
        ),
        const SizedBox(height: 16),
        ...trendingItems.map((item) => _buildTrendingCard(item)).toList(),
      ],
    );
  }

  Widget _buildTrendingCard(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (item["hot"] == true)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(color: const Color(0xFFEF4444), borderRadius: BorderRadius.circular(4)),
                  child: const Text("HOT", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                ),
              Text(item["category"], style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12)),
              const SizedBox(width: 8),
              Text("• ${item["time"]}", style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 12)),
            ],
          ),
          const SizedBox(height: 10),
          Text(item["title"], style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w500)),
          const SizedBox(height: 14),
          // Vote Bar
          Row(
            children: [
              Expanded(
                flex: item["nta"],
                child: Container(height: 6, decoration: BoxDecoration(color: const Color(0xFF10B981), borderRadius: BorderRadius.only(topLeft: Radius.circular(3), bottomLeft: Radius.circular(3)))),
              ),
              Expanded(
                flex: item["yta"],
                child: Container(height: 6, decoration: BoxDecoration(color: const Color(0xFFEF4444), borderRadius: BorderRadius.only(topRight: Radius.circular(3), bottomRight: Radius.circular(3)))),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text("${item["nta"]}% NTA", style: const TextStyle(color: Color(0xFF10B981), fontSize: 12, fontWeight: FontWeight.w600)),
              const SizedBox(width: 12),
              Text("${item["yta"]}% YTA", style: const TextStyle(color: Color(0xFFEF4444), fontSize: 12, fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAitaTab() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Row(children: [Text("⚖️ ", style: TextStyle(fontSize: 18)), Text("AITA Stories", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))]),
            Text("AI Analyzed", style: TextStyle(color: const Color(0xFF8B5CF6), fontSize: 12)),
          ],
        ),
        const SizedBox(height: 16),
        ...aitaStories.map((story) => _buildAitaCard(story)).toList(),
      ],
    );
  }

  Widget _buildAitaCard(Story story) {
    Color verdictColor = story.verdict == "NTA" ? const Color(0xFF10B981) : story.verdict == "YTA" ? const Color(0xFFEF4444) : const Color(0xFFFACC15);
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(story.title, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: verdictColor, borderRadius: BorderRadius.circular(4)),
                child: Text(story.verdict, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(story.preview, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 13), maxLines: 2, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.thumb_up_outlined, size: 14, color: Colors.white.withOpacity(0.4)),
              const SizedBox(width: 4),
              Text(story.likes, style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 12)),
              const SizedBox(width: 16),
              Icon(Icons.chat_bubble_outline, size: 14, color: Colors.white.withOpacity(0.4)),
              const SizedBox(width: 4),
              Text(story.comments, style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 12)),
              const Spacer(),
              Text("r/AmITheAsshole", style: TextStyle(color: const Color(0xFFF97316), fontSize: 12)),
              const Spacer(),
              Row(children: [
                Icon(Icons.auto_awesome, size: 12, color: const Color(0xFF8B5CF6)),
                const SizedBox(width: 4),
                Text("AI Ready", style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 11)),
              ]),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCelebrityTab() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Row(children: [Text("⭐ ", style: TextStyle(fontSize: 18)), Text("Celebrity Drama", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))]),
            Text("Exclusive", style: TextStyle(color: const Color(0xFFEC4899), fontSize: 12)),
          ],
        ),
        const SizedBox(height: 16),
        ...celebrityDramas.map((drama) => _buildCelebCard(drama)).toList(),
      ],
    );
  }

  Widget _buildCelebCard(Drama drama) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [const Color(0xFFEC4899).withOpacity(0.15), const Color(0xFFBE185D).withOpacity(0.1)],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEC4899).withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50, height: 50,
                decoration: BoxDecoration(color: const Color(0xFFEC4899).withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
                child: Center(child: Text(drama.image, style: const TextStyle(fontSize: 24))),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(drama.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                    Text("${drama.show} • ${drama.year}", style: const TextStyle(color: Color(0xFFEC4899), fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(drama.summary, style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 13)),
          const SizedBox(height: 14),
          Row(
            children: [
              Text("${drama.views} views", style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 12)),
              const SizedBox(width: 16),
              Text("${drama.likes} likes", style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 12)),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(color: const Color(0xFFEC4899).withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
                child: Row(children: [
                  const Icon(Icons.smart_toy, size: 14, color: Color(0xFFEC4899)),
                  const SizedBox(width: 6),
                  Text(drama.aiVerdict, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
                ]),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSubmitTab() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Container(
            width: 80, height: 80,
            decoration: BoxDecoration(color: const Color(0xFF8B5CF6).withOpacity(0.2), shape: BoxShape.circle),
            child: const Icon(Icons.upload_outlined, color: Color(0xFFC084FC), size: 40),
          ),
          const SizedBox(height: 20),
          const Text("Submit Your Drama", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text("Got screenshots from a viral moment? Submit them for AI analysis and community voting!", textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14)),
          const SizedBox(height: 32),
          _buildSubmitOption(Icons.chat, "Reddit AITA Story", "Paste a link or screenshot", const Color(0xFFEC4899)),
          const SizedBox(height: 12),
          _buildSubmitOption(Icons.live_tv, "Reality TV Drama", "Screenshots from your fave shows", const Color(0xFFF97316)),
          const SizedBox(height: 12),
          _buildSubmitOption(Icons.tag, "Twitter/X Drama", "Viral feuds and callouts", const Color(0xFF3B82F6)),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Row(
              children: [
                Icon(Icons.workspace_premium, color: const Color(0xFFFACC15), size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Creator Program", style: TextStyle(color: Color(0xFFFACC15), fontWeight: FontWeight.w600)),
                      Text("Are you an influencer? Partner with us to analyze drama for your audience!", style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubmitOption(IconData icon, String title, String subtitle, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [color.withOpacity(0.2), color.withOpacity(0.1)]),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: color.withOpacity(0.3), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                Text(subtitle, style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12)),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: Colors.white.withOpacity(0.5)),
        ],
      ),
    );
  }
}

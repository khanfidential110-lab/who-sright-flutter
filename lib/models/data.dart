class Story {
  final int id;
  final String title;
  final String source;
  final String likes;
  final String comments;
  final String verdict;
  final int credibility;
  final int toxicity;
  final int petty;
  final String preview;
  final String fullStory;
  final String topComment;
  final String winner;
  final String pattern;
  final List<String> flags;

  Story({
    required this.id,
    required this.title,
    required this.source,
    required this.likes,
    required this.comments,
    required this.verdict,
    required this.credibility,
    required this.toxicity,
    required this.petty,
    required this.preview,
    required this.fullStory,
    required this.topComment,
    required this.winner,
    required this.pattern,
    required this.flags,
  });
}

class Drama {
  final int id;
  final String title;
  final String show;
  final String image;
  final String year;
  final String summary;
  final String views;
  final String likes;
  final String aiVerdict;
  final int credibility;
  final int toxicity;
  final String description;
  final List<String> keyFindings;
  final String topMoment;

  Drama({
    required this.id,
    required this.title,
    required this.show,
    required this.image,
    required this.year,
    required this.summary,
    required this.views,
    required this.likes,
    required this.aiVerdict,
    required this.credibility,
    required this.toxicity,
    required this.description,
    required this.keyFindings,
    required this.topMoment,
  });
}

class AnalysisResult {
  final String type; // 'audio' or 'text'
  final DateTime timestamp;
  final String winner;
  final int confidence;
  final int toxicity;
  final String summary;
  final List<String> keyPoints;
  final List<String> flags;

  AnalysisResult({
    required this.type,
    required this.timestamp,
    required this.winner,
    required this.confidence,
    required this.toxicity,
    required this.summary,
    required this.keyPoints,
    required this.flags,
  });
}

// Static Data
final List<Story> aitaStories = [
  Story(
    id: 1,
    title: "AITA for telling my BF he ruined our vacation?",
    source: "r/AmITheAsshole",
    likes: "24.5K",
    comments: "3.2K",
    verdict: "NTA",
    credibility: 78,
    toxicity: 45,
    petty: 3,
    preview: "My boyfriend insisted on visiting his college buddy during our romantic getaway to Italy. He spent 3 days with his friend while I sat alone in the hotel...",
    fullStory: "We planned this trip for 2 years. Saved up 8,000. He knew how much this meant to me. Then 2 weeks before, he tells me his buddy lives near Rome and he HAS to see him. I said fine, one dinner. It turned into 3 full days. He said I was being dramatic and controlling. Am I the asshole for saying he ruined everything?",
    topComment: "NTA. He hijacked your romantic trip. This was about prioritizing himself.",
    winner: "You",
    pattern: "Dismissive Behavior",
    flags: ["Invalidating Feelings", "Broken Promises", "Gaslighting"]
  ),
  Story(
    id: 2,
    title: "AITA for not sharing lottery winnings with my sister?",
    source: "r/AmITheAsshole",
    likes: "45.1K",
    comments: "8.7K",
    verdict: "ESH",
    credibility: 65,
    toxicity: 58,
    petty: 4,
    preview: "I won 50K and my sister thinks she deserves half because she drove me to buy the ticket...",
    fullStory: "I won 50,000 on a scratch ticket. My sister drove me to the gas station that day because my car was in the shop. Now she is demanding 25K because she made it possible. She has told our entire family I am greedy and selfish. She makes 120K/year. I make 45K. AITA for keeping my winnings?",
    topComment: "ESH. She is being greedy, but you could throw her a few thousand as a thank you.",
    winner: "You",
    pattern: "Entitlement",
    flags: ["Guilt-tripping", "Family Manipulation", "Moving Goalposts"]
  ),
   Story(id: 3, title: "AITA for kicking out my MIL after she reorganized my kitchen?", source: "r/AmITheAsshole", likes: "32.8K", comments: "5.1K", verdict: "NTA", credibility: 82, toxicity: 52, petty: 2, preview: "She moved everything while I was at work and threw away my old spices that I had collected from travels...", fullStory: "My MIL was staying with us for a week. I came home from work to find she had completely reorganized my kitchen. Moved everything. Threw away spices I had collected from 10 years of travel because they were expired. She said she was helping. I told her to leave. My husband says I overreacted. AITA?", topComment: "NTA. She destroyed irreplaceable items and violated your space.", winner: "You", pattern: "Boundary Violation", flags: ["Dismissive", "Overstepping", "Passive Aggressive"]),
  Story(id: 4, title: "AITA for refusing to pay for my stepdaughter's wedding?", source: "r/AmITheAsshole", likes: "67.2K", comments: "12.1K", verdict: "NTA", credibility: 71, toxicity: 48, petty: 4, preview: "I have been in her life for 15 years but she wants her real dad who abandoned her to walk her down the aisle...", fullStory: "I married my wife when her daughter was 5. Her bio dad left when she was 2. I raised her, paid for her college, everything. Now she is getting married and wants her bio dad to walk her down the aisle AND wants me to pay for the 40K wedding. When I said no, she called me petty.", topComment: "NTA. She cannot have it both ways. If bio dad gets the honor, bio dad can pay.", winner: "You", pattern: "Entitlement", flags: ["Using People", "Lack of Gratitude", "Manipulation"]),
  Story(id: 5, title: "AITA for exposing my friend's fake vacation photos?", source: "r/AmITheAsshole", likes: "28.9K", comments: "4.3K", verdict: "YTA", credibility: 45, toxicity: 67, petty: 1, preview: "She has been posting Bali photos but I know she is actually at her mom's house...", fullStory: "My friend has been posting vacation photos claiming she is in Bali. I know for a fact she is at her mom's house because I drove by and saw her car. I commented Wow, Bali looks just like your mom's backyard! Now everyone is roasting her and she is not speaking to me. AITA?", topComment: "YTA. Who cares if she is faking it? You publicly humiliated her for internet points.", winner: "Them", pattern: "Public Humiliation", flags: ["Betrayal", "Pettiness", "Cruelty"]),
];

final List<Drama> celebrityDramas = [
  Drama(id: 1, title: "The Vanderpump Rules Scandal", show: "Bravo", image: "🎬", year: "2023", summary: "Analyzing the infamous text messages that broke up Scandoval", views: "2.1M", likes: "456K", aiVerdict: "Tom Was Wrong", credibility: 23, toxicity: 89, description: "When Ariana discovered months of lies through a screen recording, the internet exploded. Our AI analyzed every leaked text and public statement.", keyFindings: ["Pattern of deception spanning 7+ months", "Gaslighting detected in 34 separate messages", "DARVO tactics identified in public responses"], topMoment: "The infamous lightning excuse text scored 94% on manipulation detector"),
  Drama(id: 2, title: "Love Island UK S10: Casa Amor Betrayal", show: "ITV", image: "🏝️", year: "2024", summary: "Who was really in the wrong during Casa Amor?", views: "1.8M", likes: "312K", aiVerdict: "Both Wrong", credibility: 45, toxicity: 72, description: "Casa Amor tests relationships like nothing else. We analyzed the body language, the DMs that surfaced post-show, and every claim.", keyFindings: ["Inconsistent stories between interviews", "Body language suggested guilt before reveal", "Post-show texts contradicted on-screen claims"], topMoment: "The recoupling speech had 12 red flags in 45 seconds"),
  Drama(id: 3, title: "Bachelor Nation Messiest Breakup", show: "ABC", image: "🌹", year: "2024", summary: "The DMs that ended America's favorite couple", views: "3.4M", likes: "678K", aiVerdict: "She Was Right", credibility: 76, toxicity: 65, description: "They seemed perfect on screen. Then the screenshots leaked. Our AI dissected every message and excuse.", keyFindings: ["Timeline proves contradictory statements", "Evidence of multiple hidden conversations", "Pattern of blame-shifting across 47 messages"], topMoment: "The just a friend text thread was 847 messages long"),
  Drama(id: 4, title: "TikTok Influencer Feud", show: "Social Media", image: "📱", year: "2024", summary: "When collaborators became enemies overnight", views: "5.2M", likes: "892K", aiVerdict: "Inconclusive", credibility: 52, toxicity: 78, description: "Two creators with 50M combined followers went to war. Leaked DMs, diss tracks, and receipts flew everywhere.", keyFindings: ["Both parties edited screenshots selectively", "Original context missing from viral posts", "Financial disputes at the core not friendship"], topMoment: "The apology video had more gaslighting than actual apology"),
];

final List<String> redFlagOptions = ['Invalidating Feelings', 'Guilt-tripping', 'Deflecting', 'Silent Treatment', 'Bringing Up the Past', 'Name Calling', 'Passive Aggressive', 'Playing Victim'];
final List<String> audioRedFlags = ['Raised Voice Detected', 'Frequent Interruptions', 'Dismissive Tone', 'Sarcastic Inflection', 'Passive Aggressive Sighing', 'Extended Silence', 'Defensive Posture', 'Contemptuous Tone'];

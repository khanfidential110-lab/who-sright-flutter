import 'dart:convert';
import 'package:google_generative_ai/google_generative_ai.dart';

/// Analysis result from Gemini AI
class AnalysisResult {
  final String winner; // "Person A" or "Person B"
  final int credibility; // 0-100
  final int toxicity; // 0-100
  final int pettyLevel; // 1-5
  final String summary;
  final List<String> redFlags;
  final List<String> evidence;
  final DateTime timestamp;

  AnalysisResult({
    required this.winner,
    required this.credibility,
    required this.toxicity,
    required this.pettyLevel,
    required this.summary,
    required this.redFlags,
    required this.evidence,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  Map<String, dynamic> toJson() => {
    'winner': winner,
    'credibility': credibility,
    'toxicity': toxicity,
    'pettyLevel': pettyLevel,
    'summary': summary,
    'redFlags': redFlags,
    'evidence': evidence,
    'timestamp': timestamp.toIso8601String(),
  };

  factory AnalysisResult.fromJson(Map<String, dynamic> json) => AnalysisResult(
    winner: json['winner'] ?? 'Unknown',
    credibility: json['credibility'] ?? 50,
    toxicity: json['toxicity'] ?? 50,
    pettyLevel: json['pettyLevel'] ?? 3,
    summary: json['summary'] ?? '',
    redFlags: List<String>.from(json['redFlags'] ?? []),
    evidence: List<String>.from(json['evidence'] ?? []),
    timestamp: json['timestamp'] != null ? DateTime.parse(json['timestamp']) : DateTime.now(),
  );
}

/// Service for AI-powered argument analysis using Gemini
class GeminiService {
  GenerativeModel? _model;
  bool _isInitialized = false;
  
  /// Initialize with API key
  Future<bool> initialize(String apiKey) async {
    if (apiKey.isEmpty) {
      throw Exception("Gemini API key is required");
    }
    
    try {
      _model = GenerativeModel(
        model: 'gemini-1.5-flash',
        apiKey: apiKey,
        generationConfig: GenerationConfig(
          temperature: 0.7,
          maxOutputTokens: 2048,
        ),
      );
      _isInitialized = true;
      return true;
    } catch (e) {
      throw Exception("Failed to initialize Gemini: $e");
    }
  }

  /// Analyze an argument transcript
  Future<AnalysisResult> analyzeArgument(String transcript) async {
    if (!_isInitialized || _model == null) {
      throw Exception("GeminiService not initialized. Call initialize() first.");
    }

    final prompt = '''
You are an AI relationship analyst for the "Who's Right" app. Analyze this argument transcript and provide a fair, balanced assessment.

**Transcript:**
$transcript

**Instructions:**
Analyze the conversation and respond ONLY with valid JSON in this exact format:
{
  "winner": "Person A" or "Person B",
  "credibility": <number 0-100>,
  "toxicity": <number 0-100>,
  "pettyLevel": <number 1-5 where 1=valid concern, 5=extremely petty>,
  "summary": "<brief summary of the argument and why the winner was chosen>",
  "redFlags": ["<communication red flag 1>", "<red flag 2>", ...],
  "evidence": ["<key finding 1>", "<key finding 2>", ...]
}

Be fair and objective. Consider:
- Logical consistency of arguments
- Emotional manipulation tactics
- Who addressed the actual issue vs deflecting
- Tone and communication style
- Validity of concerns raised
''';

    try {
      final content = [Content.text(prompt)];
      final response = await _model!.generateContent(content);
      final text = response.text;
      
      if (text == null || text.isEmpty) {
        throw Exception("Empty response from Gemini");
      }

      // Extract JSON from response (handle markdown code blocks)
      String jsonStr = text;
      if (text.contains('```json')) {
        jsonStr = text.split('```json')[1].split('```')[0].trim();
      } else if (text.contains('```')) {
        jsonStr = text.split('```')[1].split('```')[0].trim();
      }
      
      final json = jsonDecode(jsonStr);
      return AnalysisResult.fromJson(json);
    } catch (e) {
      // Return a fallback result on error
      return AnalysisResult(
        winner: "Unable to determine",
        credibility: 50,
        toxicity: 50,
        pettyLevel: 3,
        summary: "Analysis could not be completed: $e",
        redFlags: [],
        evidence: [],
      );
    }
  }

  /// Generate a "peaceful rewrite" of an argument
  Future<String> generatePeacefulRewrite(String transcript) async {
    if (!_isInitialized || _model == null) {
      throw Exception("GeminiService not initialized");
    }

    final prompt = '''
Rewrite this argument in a calm, constructive, and empathetic way. 
Show how both parties could express their concerns without escalation.

**Original Argument:**
$transcript

**Instructions:**
Provide a peaceful rewrite that:
- Acknowledges both perspectives
- Uses "I feel" statements instead of accusations
- Focuses on solutions rather than blame
- Maintains respect throughout
''';

    try {
      final content = [Content.text(prompt)];
      final response = await _model!.generateContent(content);
      return response.text ?? "Could not generate peaceful rewrite.";
    } catch (e) {
      return "Error generating rewrite: $e";
    }
  }
}

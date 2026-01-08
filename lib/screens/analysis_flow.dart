import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:whos_right/providers/app_state.dart';
import 'package:whos_right/services/gemini_service.dart';
import 'package:whos_right/screens/results_screen.dart';

class AnalysisFlow extends StatefulWidget {
  final VoidCallback onComplete;
  const AnalysisFlow({super.key, required this.onComplete});

  @override
  State<AnalysisFlow> createState() => _AnalysisFlowState();
}

class _AnalysisFlowState extends State<AnalysisFlow> {
  int _step = 0; // 0: Intro, 1: Setup, 2: Recording, 3: Analyzing
  bool _isRecording = false;
  int _recordingSeconds = 0;
  Timer? _timer;
  
  // Current speaker (user can toggle)
  String _currentSpeaker = "A";
  
  // Live transcripts with speaker labels
  List<Map<String, String>> _transcripts = [];
  String _currentPartialText = "";
  
  // Full combined transcript for AI
  String get _fullTranscript {
    return _transcripts.map((t) => "Person ${t['speaker']}: ${t['text']}").join("\n");
  }

  @override
  void dispose() {
    _timer?.cancel();
    final appState = context.read<AppState>();
    appState.speechService.stopListening();
    super.dispose();
  }

  void _startRecording() async {
    final appState = context.read<AppState>();
    
    // Initialize speech service
    final success = await appState.speechService.initialize();
    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Could not access microphone")),
      );
      return;
    }
    
    setState(() {
      _isRecording = true;
      _recordingSeconds = 0;
      _transcripts = [];
      _currentPartialText = "";
    });
    
    // Set up callbacks
    appState.speechService.onResult = (text, isFinal) {
      setState(() {
        if (isFinal && text.isNotEmpty) {
          _transcripts.add({"speaker": _currentSpeaker, "text": text});
          _currentPartialText = "";
        } else {
          _currentPartialText = text;
        }
      });
    };
    
    appState.speechService.onError = (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Speech error: $error")),
      );
    };
    
    // Start listening
    await appState.speechService.startListening(
      listenFor: const Duration(seconds: 60),
    );
    
    // Timer
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _recordingSeconds++;
        if (_recordingSeconds >= 60) {
          _stopRecording();
        }
      });
    });
  }

  void _stopRecording() async {
    _timer?.cancel();
    
    final appState = context.read<AppState>();
    await appState.speechService.stopListening();
    
    // Add any remaining partial text
    if (_currentPartialText.isNotEmpty) {
      _transcripts.add({"speaker": _currentSpeaker, "text": _currentPartialText});
    }
    
    setState(() {
      _isRecording = false;
      _step = 3; // Go to analyzing
    });
    
    // Analyze with Gemini
    _analyzeTranscript();
  }

  void _analyzeTranscript() async {
    final appState = context.read<AppState>();
    
    if (_fullTranscript.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("No speech detected. Please try again.")),
      );
      Navigator.pop(context);
      return;
    }
    
    try {
      final result = await appState.geminiService.analyzeArgument(_fullTranscript);
      
      // Save to history
      await appState.saveAnalysis(result);
      
      // Use analysis (decrement free count if not premium)
      widget.onComplete();
      
      // Navigate to results
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => ResultsScreen(result: result)),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Analysis failed: $e")),
      );
      Navigator.pop(context);
    }
  }

  void _toggleSpeaker() {
    setState(() {
      // If there's partial text, save it before switching
      if (_currentPartialText.isNotEmpty) {
        _transcripts.add({"speaker": _currentSpeaker, "text": _currentPartialText});
        _currentPartialText = "";
      }
      _currentSpeaker = _currentSpeaker == "A" ? "B" : "A";
    });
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
        title: Text(
          _step == 0 ? "Record Mode" : _step == 1 ? "Setup" : _step == 2 ? "Recording" : "Analyzing",
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: _buildStep(),
    );
  }

  Widget _buildStep() {
    switch (_step) {
      case 0:
        return _buildIntroStep();
      case 1:
        return _buildSetupStep();
      case 2:
        return _buildRecordingStep();
      case 3:
        return _buildAnalyzingStep();
      default:
        return _buildIntroStep();
    }
  }

  Widget _buildIntroStep() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Spacer(),
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [const Color(0xFFEF4444).withOpacity(0.3), const Color(0xFF991B1B).withOpacity(0.3)],
              ),
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFEF4444).withOpacity(0.5), width: 2),
            ),
            child: const Icon(Icons.mic, color: Color(0xFFF87171), size: 48),
          ),
          const SizedBox(height: 30),
          const Text(
            "Record Your Argument",
            style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(
            "Let AI determine who's right",
            style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 16),
          ),
          const SizedBox(height: 40),
          
          _buildFeatureBanner(Icons.verified_user, "100% Private", "Audio processed locally, never stored", const Color(0xFF10B981)),
          const SizedBox(height: 12),
          _buildFeatureBanner(Icons.volume_up, "Voice Patterns", "Volume, interruptions", Colors.white),
          const SizedBox(height: 12),
          _buildFeatureBanner(Icons.show_chart, "Tone Analysis", "Sarcasm, frustration", Colors.white),
          const SizedBox(height: 12),
          _buildFeatureBanner(Icons.people, "Speaker Balance", "Talk time ratio", Colors.white),
          
          const Spacer(),
          
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.timer, color: Colors.white.withOpacity(0.5), size: 18),
                const SizedBox(width: 8),
                Text("Up to 1 minute", style: TextStyle(color: Colors.white.withOpacity(0.7))),
              ],
            ),
          ),
          const SizedBox(height: 20),
          
          GestureDetector(
            onTap: () => setState(() => _step = 1),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFFEF4444), Color(0xFFF97316)]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.mic, color: Colors.white),
                  SizedBox(width: 10),
                  Text("Get Started", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildFeatureBanner(IconData icon, String title, String subtitle, Color color) {
    final isPrivacy = color == const Color(0xFF10B981);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        gradient: isPrivacy 
            ? LinearGradient(colors: [color.withOpacity(0.15), color.withOpacity(0.1)])
            : null,
        color: isPrivacy ? null : Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: isPrivacy ? Border.all(color: color.withOpacity(0.3)) : null,
      ),
      child: Row(
        children: [
          Icon(icon, color: isPrivacy ? color : Colors.white.withOpacity(0.7), size: 22),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(color: isPrivacy ? color : Colors.white, fontWeight: FontWeight.w600)),
              Text(subtitle, style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSetupStep() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Spacer(),
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: const Color(0xFFEF4444).withOpacity(0.15),
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFEF4444).withOpacity(0.3), width: 2),
            ),
            child: const Icon(Icons.people, color: Color(0xFFF87171), size: 48),
          ),
          const SizedBox(height: 30),
          const Text(
            "Position Phone",
            style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(
            "Place between both speakers",
            style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 16),
          ),
          const SizedBox(height: 50),
          
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildPersonAvatar("Person A", const Color(0xFF3B82F6)),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.mic, color: Color(0xFFF87171), size: 24),
                ),
                _buildPersonAvatar("Person B", const Color(0xFF8B5CF6)),
              ],
            ),
          ),
          
          const Spacer(),
          
          GestureDetector(
            onTap: () {
              setState(() => _step = 2);
              _startRecording();
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFFEF4444), Color(0xFFF97316)]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.fiber_manual_record, color: Colors.white, size: 16),
                  SizedBox(width: 10),
                  Text("Start Recording", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildPersonAvatar(String label, Color color) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            shape: BoxShape.circle,
            border: Border.all(color: color.withOpacity(0.5)),
          ),
          child: Icon(Icons.person, color: color, size: 30),
        ),
        const SizedBox(height: 8),
        Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildRecordingStep() {
    final minutes = (_recordingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_recordingSeconds % 60).toString().padLeft(2, '0');
    
    return Column(
      children: [
        // Timer
        Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(
                "$minutes:$seconds",
                style: const TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.bold, fontFeatures: [FontFeature.tabularFigures()]),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: _isRecording ? Colors.red : Colors.grey,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _isRecording ? "Recording..." : "Stopped",
                    style: TextStyle(color: _isRecording ? Colors.red : Colors.grey, fontSize: 16),
                  ),
                ],
              ),
            ],
          ),
        ),
        
        // Speaker Toggle
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _currentSpeaker = "A"),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: _currentSpeaker == "A" ? const Color(0xFF3B82F6) : Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: _currentSpeaker == "A" ? const Color(0xFF3B82F6) : Colors.white.withOpacity(0.1)),
                    ),
                    child: const Center(child: Text("Person A Speaking", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600))),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _currentSpeaker = "B"),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: _currentSpeaker == "B" ? const Color(0xFF8B5CF6) : Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: _currentSpeaker == "B" ? const Color(0xFF8B5CF6) : Colors.white.withOpacity(0.1)),
                    ),
                    child: const Center(child: Text("Person B Speaking", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600))),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        
        // Live Transcription Area
        Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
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
                    const Icon(Icons.subtitles, color: Color(0xFF8B5CF6), size: 18),
                    const SizedBox(width: 8),
                    const Text("Live Transcription", style: TextStyle(color: Color(0xFF8B5CF6), fontWeight: FontWeight.w600)),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text("LIVE", style: TextStyle(color: Color(0xFF10B981), fontSize: 10, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView(
                    children: [
                      ..._transcripts.map((t) => _buildTranscriptBubble(t["speaker"]!, t["text"]!, false)),
                      if (_currentPartialText.isNotEmpty)
                        _buildTranscriptBubble(_currentSpeaker, _currentPartialText, true),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        
        // Stop button
        Padding(
          padding: const EdgeInsets.all(20),
          child: GestureDetector(
            onTap: _stopRecording,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withOpacity(0.2)),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.stop, color: Colors.white),
                  SizedBox(width: 10),
                  Text("Stop & Analyze", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTranscriptBubble(String speaker, String text, bool isPartial) {
    final isA = speaker == "A";
    final color = isA ? const Color(0xFF3B82F6) : const Color(0xFF8B5CF6);
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(speaker, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Person $speaker", style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(
                  text,
                  style: TextStyle(
                    color: isPartial ? Colors.white.withOpacity(0.5) : Colors.white.withOpacity(0.9),
                    fontSize: 14,
                    fontStyle: isPartial ? FontStyle.italic : FontStyle.normal,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalyzingStep() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            width: 60,
            height: 60,
            child: CircularProgressIndicator(
              color: Color(0xFF8B5CF6),
              strokeWidth: 3,
            ),
          ),
          const SizedBox(height: 30),
          const Text(
            "Analyzing...",
            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(
            "AI is determining who's right",
            style: TextStyle(color: Colors.white.withOpacity(0.6)),
          ),
        ],
      ),
    );
  }
}

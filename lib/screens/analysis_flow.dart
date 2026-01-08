import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';
import 'dart:ui'; // Correct import for FontFeature if actually used, but actually FontFeature is in dart:ui
import 'package:whos_right/widgets/common_widgets.dart';
import 'package:whos_right/screens/results_screen.dart';
import 'package:whos_right/models/data.dart';

class AnalysisFlow extends StatefulWidget {
  final VoidCallback onComplete;
  
  const AnalysisFlow({super.key, required this.onComplete});

  @override
  State<AnalysisFlow> createState() => _AnalysisFlowState();
}

class _AnalysisFlowState extends State<AnalysisFlow> {
  int _stage = 0; // 0: input, 1: recording, 2: analyzing
  bool _isRecording = false;
  int _recordDuration = 0;
  Timer? _timer;
  
  // Analysis Mock Data
  final List<String> _analysisSteps = [
    "Transcribing audio...",
    "Analyzing tone and pitch...",
    "Detecting logical fallacies...",
    "Checking historical context...",
    "Generating final verdict..."
  ];
  int _currentAnalysisStep = 0;

  void _toggleRecording() {
    if (_isRecording) {
      _stopRecording();
    } else {
      _startRecording();
    }
  }

  void _startRecording() {
    setState(() {
      _isRecording = true;
      _stage = 1;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _recordDuration++;
      });
    });
  }

  void _stopRecording() {
    _timer?.cancel();
    setState(() {
      _isRecording = false;
      _stage = 2; // Analyzing
    });
    _startAnalysis();
  }

  void _startAnalysis() {
    // Simulate analysis steps
    int step = 0;
    Timer.periodic(const Duration(milliseconds: 1500), (timer) {
      if (step >= _analysisSteps.length) {
        timer.cancel();
        _finishAnalysis();
      } else {
        setState(() {
          _currentAnalysisStep = step;
        });
        step++;
      }
    });
  }

  void _finishAnalysis() {
    widget.onComplete();
    // Create mock result
    final result = AnalysisResult(
      type: 'audio',
      timestamp: DateTime.now(),
      winner: Random().nextBool() ? "You" : "Them",
      confidence: 85 + Random().nextInt(14),
      toxicity: 40 + Random().nextInt(40),
      summary: "The analysis detects a significant imbalance in listening patterns. While 'You' maintained a consistent tone, 'Them' exhibited frequent interruptions and deflection tactics.",
      keyPoints: ["High volume detected at 0:45", "Defensive language used by 'Them'", "Valid points raised by 'You' were ignored"],
      flags: ["Interrupting", "Deflection", "Raised Voice"],
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => ResultsScreen(result: result)),
    );
  }

  String _formatDuration(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _stage == 2 ? _buildAnalyzingView() : _buildRecordView(),
    );
  }

  Widget _buildRecordView() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "Explain the Situation",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          _isRecording ? "Listening..." : "Tap to start recording",
          style: TextStyle(
            color: Colors.white.withOpacity(0.6),
            fontSize: 16,
          ),
        ),
        
        const SizedBox(height: 60),
        
        // Timer
        if (_isRecording)
          Text(
            _formatDuration(_recordDuration),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 48,
              fontWeight: FontWeight.bold,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
        
        if (!_isRecording) const SizedBox(height: 48),

        const SizedBox(height: 60),
        
        // Record Button
        Center(
          child: GestureDetector(
            onTap: _toggleRecording,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: _isRecording 
                      ? [const Color(0xFFEF4444), const Color(0xFFB91C1C)]
                      : [const Color(0xFF8B5CF6), const Color(0xFFD946EF)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: (_isRecording ? Colors.red : Colors.purple).withOpacity(0.4),
                    blurRadius: 30,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Icon(
                _isRecording ? Icons.stop : Icons.mic,
                color: Colors.white,
                size: 40,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAnalyzingView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 200,
                height: 200,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.purple.withOpacity(0.3),
                ),
              ),
              SizedBox(
                width: 200,
                height: 200,
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: const Duration(seconds: 8),
                  builder: (context, value, _) => CircularProgressIndicator(
                    value: value,
                    strokeWidth: 2,
                    color: Colors.purpleAccent,
                  ),
                ),
              ),
              const Icon(Icons.psychology, color: Colors.white, size: 60),
            ],
          ),
          const SizedBox(height: 40),
          Text(
            _analysisSteps[_currentAnalysisStep],
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

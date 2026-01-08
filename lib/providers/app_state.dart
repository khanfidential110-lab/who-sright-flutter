import 'package:flutter/material.dart';
import 'package:whos_right/services/speech_service.dart';
import 'package:whos_right/services/gemini_service.dart';
import 'package:whos_right/services/storage_service.dart';
import 'package:whos_right/services/purchase_service.dart';

/// Global app state using ChangeNotifier
class AppState extends ChangeNotifier {
  // Services
  final SpeechService speechService = SpeechService();
  final GeminiService geminiService = GeminiService();
  final StorageService storageService = StorageService();
  final PurchaseService purchaseService = PurchaseService();
  
  // State
  bool _isInitialized = false;
  bool _isPremium = false;
  int _freeAnalysesLeft = 3;
  int _totalAnalyses = 0;
  int _winRate = 0;
  String? _geminiApiKey;
  List<AnalysisResult> _history = [];
  
  // Getters
  bool get isInitialized => _isInitialized;
  bool get isPremium => _isPremium;
  int get freeAnalysesLeft => _freeAnalysesLeft;
  int get totalAnalyses => _totalAnalyses;
  int get winRate => _winRate;
  bool get hasGeminiKey => _geminiApiKey != null && _geminiApiKey!.isNotEmpty;
  List<AnalysisResult> get history => _history;

  /// Initialize all services
  Future<void> initialize() async {
    if (_isInitialized) return;
    
    // Initialize storage first
    await storageService.initialize();
    
    // Load saved state
    _isPremium = await storageService.getIsPremium();
    _freeAnalysesLeft = await storageService.getFreeAnalysesLeft();
    _totalAnalyses = await storageService.getTotalAnalyses();
    _winRate = await storageService.getWinRate();
    _history = await storageService.getAnalysisHistory();
    _geminiApiKey = await storageService.getGeminiApiKey();
    
    // Initialize Gemini if we have a key
    if (_geminiApiKey != null && _geminiApiKey!.isNotEmpty) {
      try {
        await geminiService.initialize(_geminiApiKey!);
      } catch (e) {
        debugPrint("Failed to initialize Gemini: $e");
      }
    }
    
    // Initialize purchases
    await purchaseService.initialize();
    purchaseService.onPremiumStatusChanged = (isPremium) {
      _isPremium = isPremium;
      storageService.setIsPremium(isPremium);
      notifyListeners();
    };
    
    _isInitialized = true;
    notifyListeners();
  }

  /// Set Gemini API key
  Future<void> setGeminiApiKey(String key) async {
    _geminiApiKey = key;
    await storageService.setGeminiApiKey(key);
    await geminiService.initialize(key);
    notifyListeners();
  }

  /// Use one free analysis (for non-premium users)
  Future<void> useAnalysis() async {
    if (!_isPremium && _freeAnalysesLeft > 0) {
      _freeAnalysesLeft--;
      await storageService.setFreeAnalysesLeft(_freeAnalysesLeft);
      notifyListeners();
    }
  }

  /// Save an analysis result
  Future<void> saveAnalysis(AnalysisResult result) async {
    await storageService.saveAnalysis(result);
    _history = await storageService.getAnalysisHistory();
    _totalAnalyses = await storageService.getTotalAnalyses();
    _winRate = await storageService.getWinRate();
    notifyListeners();
  }

  /// Upgrade to premium
  Future<void> upgradeToPremium() async {
    _isPremium = true;
    await storageService.setIsPremium(true);
    notifyListeners();
  }

  /// Check if user can analyze
  bool canAnalyze() {
    return _isPremium || _freeAnalysesLeft > 0;
  }

  /// Refresh stats from storage
  Future<void> refreshStats() async {
    _totalAnalyses = await storageService.getTotalAnalyses();
    _winRate = await storageService.getWinRate();
    _history = await storageService.getAnalysisHistory();
    notifyListeners();
  }
}

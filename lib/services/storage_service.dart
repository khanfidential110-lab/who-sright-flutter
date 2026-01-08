import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:whos_right/services/gemini_service.dart';

/// Service for local data persistence
class StorageService {
  static const String _keyHistory = 'analysis_history';
  static const String _keyTotalAnalyses = 'total_analyses';
  static const String _keyWins = 'wins';
  static const String _keyLosses = 'losses';
  static const String _keyIsPremium = 'is_premium';
  static const String _keyFreeAnalysesLeft = 'free_analyses_left';
  static const String _keyGeminiApiKey = 'gemini_api_key';
  
  SharedPreferences? _prefs;

  /// Initialize the storage service
  Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
  }

  SharedPreferences get _preferences {
    if (_prefs == null) {
      throw Exception("StorageService not initialized. Call initialize() first.");
    }
    return _prefs!;
  }

  // ==================== ANALYSIS HISTORY ====================

  /// Save an analysis result to history
  Future<void> saveAnalysis(AnalysisResult result) async {
    final history = await getAnalysisHistory();
    history.insert(0, result); // Add to beginning
    
    // Keep only last 50 analyses
    if (history.length > 50) {
      history.removeRange(50, history.length);
    }
    
    final jsonList = history.map((r) => r.toJson()).toList();
    await _preferences.setString(_keyHistory, jsonEncode(jsonList));
    
    // Update stats
    await incrementTotalAnalyses();
    if (result.winner == "Person A") {
      await incrementWins();
    } else {
      await incrementLosses();
    }
  }

  /// Get all analysis history
  Future<List<AnalysisResult>> getAnalysisHistory() async {
    final jsonStr = _preferences.getString(_keyHistory);
    if (jsonStr == null) return [];
    
    try {
      final jsonList = jsonDecode(jsonStr) as List;
      return jsonList.map((json) => AnalysisResult.fromJson(json)).toList();
    } catch (e) {
      return [];
    }
  }

  /// Clear all history
  Future<void> clearHistory() async {
    await _preferences.remove(_keyHistory);
  }

  // ==================== STATS ====================

  Future<int> getTotalAnalyses() async {
    return _preferences.getInt(_keyTotalAnalyses) ?? 0;
  }

  Future<void> incrementTotalAnalyses() async {
    final current = await getTotalAnalyses();
    await _preferences.setInt(_keyTotalAnalyses, current + 1);
  }

  Future<int> getWins() async {
    return _preferences.getInt(_keyWins) ?? 0;
  }

  Future<void> incrementWins() async {
    final current = await getWins();
    await _preferences.setInt(_keyWins, current + 1);
  }

  Future<int> getLosses() async {
    return _preferences.getInt(_keyLosses) ?? 0;
  }

  Future<void> incrementLosses() async {
    final current = await getLosses();
    await _preferences.setInt(_keyLosses, current + 1);
  }

  /// Get win rate as percentage (0-100)
  Future<int> getWinRate() async {
    final total = await getTotalAnalyses();
    if (total == 0) return 0;
    
    final wins = await getWins();
    return ((wins / total) * 100).round();
  }

  // ==================== PREMIUM STATUS ====================

  Future<bool> getIsPremium() async {
    return _preferences.getBool(_keyIsPremium) ?? false;
  }

  Future<void> setIsPremium(bool value) async {
    await _preferences.setBool(_keyIsPremium, value);
  }

  Future<int> getFreeAnalysesLeft() async {
    return _preferences.getInt(_keyFreeAnalysesLeft) ?? 3;
  }

  Future<void> setFreeAnalysesLeft(int value) async {
    await _preferences.setInt(_keyFreeAnalysesLeft, value);
  }

  Future<void> decrementFreeAnalyses() async {
    final current = await getFreeAnalysesLeft();
    if (current > 0) {
      await _preferences.setInt(_keyFreeAnalysesLeft, current - 1);
    }
  }

  // ==================== API KEY ====================

  Future<String?> getGeminiApiKey() async {
    return _preferences.getString(_keyGeminiApiKey);
  }

  Future<void> setGeminiApiKey(String key) async {
    await _preferences.setString(_keyGeminiApiKey, key);
  }

  // ==================== RESET ====================

  /// Reset all user data
  Future<void> resetAll() async {
    await _preferences.clear();
  }
}

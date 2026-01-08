import 'package:speech_to_text/speech_to_text.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:permission_handler/permission_handler.dart';

/// Service for real-time speech-to-text transcription
class SpeechService {
  final SpeechToText _speechToText = SpeechToText();
  bool _isInitialized = false;
  bool _isListening = false;
  
  // Callbacks
  Function(String text, bool isFinal)? onResult;
  Function(String error)? onError;
  Function()? onListeningStarted;
  Function()? onListeningStopped;
  
  bool get isListening => _isListening;
  bool get isAvailable => _isInitialized;

  /// Initialize the speech recognition service
  Future<bool> initialize() async {
    if (_isInitialized) return true;
    
    // Request microphone permission
    final status = await Permission.microphone.request();
    if (!status.isGranted) {
      onError?.call("Microphone permission denied");
      return false;
    }
    
    try {
      _isInitialized = await _speechToText.initialize(
        onError: (error) {
          onError?.call(error.errorMsg);
          _isListening = false;
        },
        onStatus: (status) {
          if (status == 'notListening') {
            _isListening = false;
            onListeningStopped?.call();
          }
        },
      );
      return _isInitialized;
    } catch (e) {
      onError?.call("Failed to initialize speech recognition: $e");
      return false;
    }
  }

  /// Start listening for speech
  Future<void> startListening({
    String localeId = 'en_US',
    Duration? listenFor,
    Duration? pauseFor,
  }) async {
    if (!_isInitialized) {
      final success = await initialize();
      if (!success) return;
    }
    
    if (_isListening) return;
    
    _isListening = true;
    onListeningStarted?.call();
    
    await _speechToText.listen(
      onResult: _onSpeechResult,
      localeId: localeId,
      listenFor: listenFor ?? const Duration(seconds: 60),
      pauseFor: pauseFor ?? const Duration(seconds: 3),
      partialResults: true,
      listenMode: ListenMode.dictation,
    );
  }

  void _onSpeechResult(SpeechRecognitionResult result) {
    onResult?.call(result.recognizedWords, result.finalResult);
  }

  /// Stop listening
  Future<void> stopListening() async {
    if (!_isListening) return;
    
    await _speechToText.stop();
    _isListening = false;
    onListeningStopped?.call();
  }

  /// Cancel listening without results
  Future<void> cancelListening() async {
    await _speechToText.cancel();
    _isListening = false;
    onListeningStopped?.call();
  }

  /// Get available locales
  Future<List<LocaleName>> getLocales() async {
    if (!_isInitialized) await initialize();
    return await _speechToText.locales();
  }

  /// Dispose resources
  void dispose() {
    _speechToText.cancel();
    _isListening = false;
  }
}

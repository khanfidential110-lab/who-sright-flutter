import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:whos_right/providers/app_state.dart';

/// Screen for setting up the Gemini API key
class ApiKeyScreen extends StatefulWidget {
  const ApiKeyScreen({super.key});

  @override
  State<ApiKeyScreen> createState() => _ApiKeyScreenState();
}

class _ApiKeyScreenState extends State<ApiKeyScreen> {
  final _controller = TextEditingController();
  bool _isLoading = false;
  String? _error;

  Future<void> _saveKey() async {
    final key = _controller.text.trim();
    if (key.isEmpty) {
      setState(() => _error = "Please enter your API key");
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      await context.read<AppState>().setGeminiApiKey(key);
    } catch (e) {
      setState(() => _error = "Invalid API key: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0F),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              
              // Icon
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [const Color(0xFF8B5CF6).withOpacity(0.3), const Color(0xFF6D28D9).withOpacity(0.3)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(Icons.key, color: Color(0xFFA78BFA), size: 40),
              ),
              const SizedBox(height: 24),
              
              // Title
              const Text(
                "Setup Gemini AI",
                style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Text(
                "Enter your Gemini API key to power the AI analysis features.",
                style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 16),
              ),
              const SizedBox(height: 32),
              
              // Input
              TextField(
                controller: _controller,
                style: const TextStyle(color: Colors.white),
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "Paste your Gemini API key",
                  hintStyle: TextStyle(color: Colors.white.withOpacity(0.3)),
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.05),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFF8B5CF6)),
                  ),
                  errorText: _error,
                ),
              ),
              const SizedBox(height: 16),
              
              // Get API Key link
              GestureDetector(
                onTap: () {
                  // In production, you'd use url_launcher to open this
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Visit: https://aistudio.google.com/app/apikey")),
                  );
                },
                child: Row(
                  children: [
                    Icon(Icons.open_in_new, color: const Color(0xFF8B5CF6), size: 16),
                    const SizedBox(width: 8),
                    const Text(
                      "Get a free API key from Google AI Studio",
                      style: TextStyle(color: Color(0xFF8B5CF6), fontSize: 14),
                    ),
                  ],
                ),
              ),
              
              const Spacer(),
              
              // Continue Button
              GestureDetector(
                onTap: _isLoading ? null : _saveKey,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFF8B5CF6), Color(0xFF6D28D9)]),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: _isLoading
                        ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                        : const Text("Continue", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

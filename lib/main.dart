import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'providers/app_state.dart';
import 'screens/home_screen.dart';
import 'screens/api_key_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppState(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Who's Right",
      debugShowCheckedModeBanner: false,
      theme: _buildDarkTheme(),
      home: const AppInitializer(),
    );
  }

  ThemeData _buildDarkTheme() {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xFF0A0A0F),
      textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF8B5CF6),
        secondary: Color(0xFFD946EF),
        surface: Color(0xFF1F1F29),
      ),
      useMaterial3: true,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
    );
  }
}

/// Widget that handles app initialization
class AppInitializer extends StatefulWidget {
  const AppInitializer({super.key});

  @override
  State<AppInitializer> createState() => _AppInitializerState();
}

class _AppInitializerState extends State<AppInitializer> {
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    final appState = context.read<AppState>();
    await appState.initialize();
    setState(() => _initialized = true);
  }

  @override
  Widget build(BuildContext context) {
    if (!_initialized) {
      return const Scaffold(
        backgroundColor: Color(0xFF0A0A0F),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(color: Color(0xFF8B5CF6)),
              SizedBox(height: 20),
              Text("Loading...", style: TextStyle(color: Colors.white60)),
            ],
          ),
        ),
      );
    }

    return Consumer<AppState>(
      builder: (context, appState, _) {
        // If no Gemini API key, show setup screen
        if (!appState.hasGeminiKey) {
          return const ApiKeyScreen();
        }
        
        return HomeScreen(
          isPremium: appState.isPremium,
          freeAnalysesLeft: appState.freeAnalysesLeft,
          totalAnalyses: appState.totalAnalyses,
          winRate: appState.winRate,
          onUpgrade: () {
            // Navigate to paywall
          },
          onUseAnalysis: () {
            appState.useAnalysis();
          },
        );
      },
    );
  }
}

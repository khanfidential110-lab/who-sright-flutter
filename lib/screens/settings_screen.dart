import 'package:flutter/material.dart';
import 'package:whos_right/widgets/common_widgets.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0F),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Settings", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Support Section
          _buildSectionHeader("Support"),
          const SizedBox(height: 12),
          _buildSettingsItem(Icons.mail, "Contact Support", () {}),
          const SizedBox(height: 8),
          _buildSettingsItem(Icons.privacy_tip, "Privacy Policy", () {}),
          const SizedBox(height: 8),
          _buildSettingsItem(Icons.restore, "Restore Purchases", () {}),
          
          const SizedBox(height: 32),
          
          // About Section
          _buildSectionHeader("About"),
          const SizedBox(height: 12),
          _buildSettingsItem(Icons.info, "App Version", () {}, trailing: "1.0.0"),
          
          const SizedBox(height: 32),
          
          Center(
            child: Text(
              "Who's Right © 2026",
              style: TextStyle(color: Colors.white.withOpacity(0.3)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          color: Colors.white.withOpacity(0.5),
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildSettingsItem(IconData icon, String title, VoidCallback onTap, {String? trailing}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white.withOpacity(0.7), size: 22),
            const SizedBox(width: 14),
            Expanded(
              child: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
            ),
            if (trailing != null)
              Text(trailing, style: TextStyle(color: Colors.white.withOpacity(0.5)))
            else
              Icon(Icons.chevron_right, color: Colors.white.withOpacity(0.3)),
          ],
        ),
      ),
    );
  }
}

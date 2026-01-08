import 'package:flutter/material.dart';
import 'package:whos_right/main.dart'; // For themeController
import 'package:whos_right/widgets/common_widgets.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Settings", style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Theme Section
          _buildSectionHeader(context, "Appearance"),
          const SizedBox(height: 12),
          GlassContainer(
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blueAccent.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  isDark ? Icons.dark_mode : Icons.light_mode,
                  color: Colors.blueAccent,
                ),
              ),
              title: Text("Dark Mode", style: TextStyle(color: textColor, fontWeight: FontWeight.w600)),
              trailing: Switch(
                value: themeController.isDarkMode,
                onChanged: (val) => themeController.toggleTheme(),
                activeColor: Colors.blueAccent,
              ),
            ),
          ),
          
          const SizedBox(height: 32),
          
          // Support Section
          _buildSectionHeader(context, "Support"),
          const SizedBox(height: 12),
          GlassContainer(
            child: Column(
              children: [
                _buildSettingsItem(context, Icons.mail, "Contact Support", () {}, isLast: false),
                _buildSettingsItem(context, Icons.privacy_tip, "Privacy Policy", () {}, isLast: false),
                _buildSettingsItem(context, Icons.restore, "Restore Purchases", () {}, isLast: true),
              ],
            ),
          ),
          
          const SizedBox(height: 32),
          
          Center(
            child: Text(
              "Version 1.0.0",
              style: TextStyle(color: isDark ? Colors.white38 : Colors.black38),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          color: isDark ? Colors.white54 : Colors.black54,
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildSettingsItem(BuildContext context, IconData icon, String title, VoidCallback onTap, {required bool isLast}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;

    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          onTap: onTap,
          leading: Icon(icon, color: isDark ? Colors.white70 : Colors.black54, size: 22),
          title: Text(title, style: TextStyle(color: textColor, fontWeight: FontWeight.w500)),
          trailing: Icon(Icons.chevron_right, color: isDark ? Colors.white24 : Colors.black26),
        ),
        if (!isLast)
          Divider(color: isDark ? Colors.white10 : Colors.black.withOpacity(0.05), height: 1),
      ],
    );
  }
}

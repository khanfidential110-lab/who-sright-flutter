import 'package:flutter/material.dart';
import 'package:whos_right/widgets/common_widgets.dart';

class PaywallScreen extends StatelessWidget {
  final VoidCallback onUpgrade;

  const PaywallScreen({super.key, required this.onUpgrade});

  @override
  Widget build(BuildContext context) {
    // 3D Metallic Abstract Background from Freepik (Concept URL)
    // Utilizing a network image or asset for the background
    const bgImage = "https://img.freepik.com/free-photo/abstract-metallic-fluid-with-orange-blue-light_4183425-26.jpg"; 

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 1. Immersive Background
          Image.network(
            bgImage,
            fit: BoxFit.cover,
            loadingBuilder: (ctx, child, loadingProgress) {
              if (loadingProgress == null) return child;
               // Fallback gradient while loading
              return Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF0F172A), Color(0xFF1E1B4B)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  )
                ),
              );
            },
            errorBuilder: (ctx, err, stack) => Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF0F172A), Color(0xFF312E81)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                ),
            ),
          ),
          
          // 2. Dark Overlay for readability
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withOpacity(0.0),
                  Colors.black.withOpacity(0.6),
                  Colors.black.withOpacity(0.9),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),

          // 3. Content - Bottom Sheet Style
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Close Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: IconButton(
                      icon: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.3),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.close, color: Colors.white, size: 20),
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
                
                const Spacer(),
                
                // Bottom Sheet Content
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFACC15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          "PREMIUM",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        "Unlock Full\nIntelligence.",
                        style: TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          height: 1.1,
                          letterSpacing: -1,
                        ),
                      ),
                      const SizedBox(height: 24),
                      
                      _buildCheckItem("Unlimited AI Analyses"),
                      _buildCheckItem("Deep Psychological Insights"),
                      _buildCheckItem("No Ads & Priority Support"),
                      
                      const SizedBox(height: 32),
                      
                      // Pricing Toggle (Simplified for UI)
                      Row(
                        children: [
                          Expanded(
                            child: _buildPriceCard(
                              title: "Monthly",
                              price: "\$4.99",
                              period: "/mo",
                              isSelected: false,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildPriceCard(
                              title: "Yearly",
                              price: "\$29.99",
                              period: "/yr",
                              isSelected: true,
                              badge: "SAVE 50%",
                            ),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 24),
                      
                      GradientButton(
                        onTap: () {
                          onUpgrade();
                          Navigator.pop(context);
                        },
                        text: "Start Free Trial",
                        colors: const [Color(0xFFFACC15), Color(0xFFF97316)],
                        icon: Icons.flash_on,
                      ),
                      
                      const SizedBox(height: 16),
                      const Center(
                        child: Text(
                          "3 days free, then \$29.99/year. Cancel anytime.",
                          style: TextStyle(color: Colors.white54, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Color(0xFFFACC15), size: 20),
          const SizedBox(width: 12),
          Text(text, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildPriceCard({
    required String title,
    required String price,
    required String period,
    required bool isSelected,
    String? badge,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFFACC15).withOpacity(0.15) : Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSelected ? const Color(0xFFFACC15) : Colors.white.withOpacity(0.1),
          width: 2,
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          if (badge != null)
             Positioned(
               top: -24,
               right: -8,
               child: Container(
                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                 decoration: BoxDecoration(
                   color: const Color(0xFFFACC15),
                   borderRadius: BorderRadius.circular(4),
                 ),
                 child: Text(
                   badge,
                   style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 10),
                 ),
               ),
             ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.white54,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    price,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    period,
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

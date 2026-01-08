import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:whos_right/providers/app_state.dart';
import 'package:whos_right/services/purchase_service.dart';

class PaywallScreen extends StatefulWidget {
  final VoidCallback onUpgrade;
  const PaywallScreen({super.key, required this.onUpgrade});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  bool _isYearly = true;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _setupPurchaseCallbacks();
  }

  void _setupPurchaseCallbacks() {
    final purchaseService = context.read<AppState>().purchaseService;
    
    purchaseService.onPurchaseCompleted = () {
      widget.onUpgrade();
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("🎉 Welcome to Pro! Enjoy unlimited analyses.")),
      );
    };
    
    purchaseService.onPurchasePending = () {
      setState(() => _isLoading = true);
    };
    
    purchaseService.onError = (error) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error)),
      );
    };
  }

  void _purchase() async {
    final purchaseService = context.read<AppState>().purchaseService;
    
    final product = _isYearly 
        ? purchaseService.yearlyProduct 
        : purchaseService.monthlyProduct;
    
    if (product == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Products not available. Please try again later.")),
      );
      return;
    }
    
    setState(() => _isLoading = true);
    await purchaseService.purchase(product);
  }

  void _restore() async {
    final purchaseService = context.read<AppState>().purchaseService;
    setState(() => _isLoading = true);
    await purchaseService.restorePurchases();
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final purchaseService = context.read<AppState>().purchaseService;
    
    // Get prices from store or use placeholders
    final monthlyPrice = purchaseService.monthlyProduct?.price ?? "\$4.99";
    final yearlyPrice = purchaseService.yearlyProduct?.price ?? "\$29.99";
    
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0F),
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  const Color(0xFF8B5CF6).withOpacity(0.3),
                  const Color(0xFF0A0A0F),
                ],
              ),
            ),
          ),
          
          SafeArea(
            child: Column(
              children: [
                // Close button
                Align(
                  alignment: Alignment.topLeft,
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        // Premium badge
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(colors: [Color(0xFFFACC15), Color(0xFFF97316)]),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.workspace_premium, color: Colors.white, size: 48),
                        ),
                        const SizedBox(height: 24),
                        
                        const Text(
                          "Unlock Pro",
                          style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Unlimited AI argument analysis",
                          style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 16),
                        ),
                        const SizedBox(height: 32),
                        
                        // Features
                        _buildFeature(Icons.all_inclusive, "Unlimited Analyses", "No more daily limits"),
                        _buildFeature(Icons.history, "Full History", "Access all past verdicts"),
                        _buildFeature(Icons.insights, "Deep Insights", "Communication health tracking"),
                        _buildFeature(Icons.psychology, "AI Coaching", "Tips to argue better"),
                        _buildFeature(Icons.support_agent, "Priority Support", "Get help when you need it"),
                        const SizedBox(height: 32),
                        
                        // Pricing toggle
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => setState(() => _isYearly = false),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 16),
                                    decoration: BoxDecoration(
                                      color: !_isYearly ? Colors.white.withOpacity(0.1) : Colors.transparent,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Column(
                                      children: [
                                        const Text("Monthly", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                                        Text(monthlyPrice, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                                        Text("/month", style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12)),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => setState(() => _isYearly = true),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 16),
                                    decoration: BoxDecoration(
                                      gradient: _isYearly ? const LinearGradient(colors: [Color(0xFF8B5CF6), Color(0xFF6D28D9)]) : null,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            const Text("Yearly", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                                            const SizedBox(width: 6),
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                              decoration: BoxDecoration(
                                                color: const Color(0xFF10B981),
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                              child: const Text("SAVE 50%", style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
                                            ),
                                          ],
                                        ),
                                        Text(yearlyPrice, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                                        Text("/year", style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12)),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        
                        // Subscribe button
                        GestureDetector(
                          onTap: _isLoading ? null : _purchase,
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(colors: [Color(0xFFEC4899), Color(0xFFF97316)]),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Center(
                              child: _isLoading
                                  ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                                  : const Text("Start Free Trial", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        
                        // Restore purchases
                        GestureDetector(
                          onTap: _restore,
                          child: Text(
                            "Restore Purchases",
                            style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 14),
                          ),
                        ),
                        const SizedBox(height: 16),
                        
                        // Legal
                        Text(
                          "Cancel anytime. Subscription auto-renews unless cancelled at least 24 hours before the end of the current period.",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeature(IconData icon, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF8B5CF6).withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: const Color(0xFFA78BFA), size: 20),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
              Text(subtitle, style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12)),
            ],
          ),
          const Spacer(),
          const Icon(Icons.check_circle, color: Color(0xFF10B981), size: 20),
        ],
      ),
    );
  }
}

import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

/// In-App Purchase product IDs
class ProductIds {
  static const String monthlySubscription = 'com.whosright.pro.monthly';
  static const String yearlySubscription = 'com.whosright.pro.yearly';
  
  static Set<String> get all => {monthlySubscription, yearlySubscription};
}

/// Service for handling in-app purchases (Apple App Store & Google Play)
class PurchaseService {
  final InAppPurchase _iap = InAppPurchase.instance;
  
  StreamSubscription<List<PurchaseDetails>>? _subscription;
  
  List<ProductDetails> products = [];
  bool isAvailable = false;
  bool isPremium = false;
  
  // Callbacks
  Function(bool isPremium)? onPremiumStatusChanged;
  Function(String error)? onError;
  Function()? onPurchaseCompleted;
  Function()? onPurchasePending;

  /// Initialize the purchase service
  Future<void> initialize() async {
    isAvailable = await _iap.isAvailable();
    
    if (!isAvailable) {
      debugPrint("In-app purchases not available on this device");
      return;
    }

    // Listen to purchase updates
    _subscription = _iap.purchaseStream.listen(
      _onPurchaseUpdate,
      onError: (error) {
        onError?.call("Purchase error: $error");
      },
    );

    // Load products
    await loadProducts();
    
    // Restore previous purchases
    await restorePurchases();
  }

  /// Load available products from the store
  Future<void> loadProducts() async {
    if (!isAvailable) return;
    
    final response = await _iap.queryProductDetails(ProductIds.all);
    
    if (response.notFoundIDs.isNotEmpty) {
      debugPrint("Products not found: ${response.notFoundIDs}");
    }
    
    products = response.productDetails;
    debugPrint("Loaded ${products.length} products");
  }

  /// Handle purchase updates
  void _onPurchaseUpdate(List<PurchaseDetails> purchaseDetailsList) {
    for (var purchase in purchaseDetailsList) {
      _handlePurchase(purchase);
    }
  }

  void _handlePurchase(PurchaseDetails purchase) async {
    switch (purchase.status) {
      case PurchaseStatus.pending:
        onPurchasePending?.call();
        break;
        
      case PurchaseStatus.purchased:
      case PurchaseStatus.restored:
        // Verify the purchase (in production, do server-side verification)
        final valid = await _verifyPurchase(purchase);
        if (valid) {
          isPremium = true;
          onPremiumStatusChanged?.call(true);
          onPurchaseCompleted?.call();
        }
        
        // Complete the purchase
        if (purchase.pendingCompletePurchase) {
          await _iap.completePurchase(purchase);
        }
        break;
        
      case PurchaseStatus.error:
        onError?.call(purchase.error?.message ?? "Purchase failed");
        if (purchase.pendingCompletePurchase) {
          await _iap.completePurchase(purchase);
        }
        break;
        
      case PurchaseStatus.canceled:
        if (purchase.pendingCompletePurchase) {
          await _iap.completePurchase(purchase);
        }
        break;
    }
  }

  /// Verify purchase (simplified - in production, verify on your server)
  Future<bool> _verifyPurchase(PurchaseDetails purchase) async {
    // TODO: Implement server-side verification
    // For now, we trust the purchase
    return true;
  }

  /// Purchase a product
  Future<void> purchase(ProductDetails product) async {
    if (!isAvailable) {
      onError?.call("In-app purchases not available");
      return;
    }
    
    final purchaseParam = PurchaseParam(productDetails: product);
    
    // All products are subscriptions in this app
    try {
      await _iap.buyNonConsumable(purchaseParam: purchaseParam);
    } catch (e) {
      onError?.call("Failed to initiate purchase: $e");
    }
  }

  /// Restore previous purchases
  Future<void> restorePurchases() async {
    if (!isAvailable) return;
    
    try {
      await _iap.restorePurchases();
    } catch (e) {
      onError?.call("Failed to restore purchases: $e");
    }
  }

  /// Get product by ID
  ProductDetails? getProduct(String productId) {
    try {
      return products.firstWhere((p) => p.id == productId);
    } catch (e) {
      return null;
    }
  }

  /// Get monthly subscription product
  ProductDetails? get monthlyProduct => getProduct(ProductIds.monthlySubscription);
  
  /// Get yearly subscription product
  ProductDetails? get yearlyProduct => getProduct(ProductIds.yearlySubscription);

  /// Dispose resources
  void dispose() {
    _subscription?.cancel();
  }
}

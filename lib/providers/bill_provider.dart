import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product_model.dart';

class BillProvider extends ChangeNotifier {
  List<ProductModel> _billItems = [];
  double _taxPercent = 18.0;
  String _shopName = 'My Shop';

  List<ProductModel> get billItems => _billItems;
  double get taxPercent => _taxPercent;
  String get shopName => _shopName;

  int get totalItemCount =>
      _billItems.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal =>
      _billItems.fold(0.0, (sum, item) => sum + (item.price * item.quantity));

  double get taxAmount => subtotal * _taxPercent / 100;

  double get totalAmount => subtotal + taxAmount;

  void addItem(ProductModel product) {
    final existingIndex =
        _billItems.indexWhere((item) => item.barcode == product.barcode);

    if (existingIndex != -1) {
      _billItems[existingIndex].quantity += product.quantity;
    } else {
      _billItems.add(product);
    }
    notifyListeners();
  }

  void removeItem(String barcode) {
    _billItems.removeWhere((item) => item.barcode == barcode);
    notifyListeners();
  }

  void incrementQuantity(String barcode) {
    final index = _billItems.indexWhere((item) => item.barcode == barcode);
    if (index != -1) {
      _billItems[index].quantity++;
      notifyListeners();
    }
  }

  void decrementQuantity(String barcode) {
    final index = _billItems.indexWhere((item) => item.barcode == barcode);
    if (index != -1) {
      if (_billItems[index].quantity > 1) {
        _billItems[index].quantity--;
      } else {
        _billItems.removeAt(index);
      }
      notifyListeners();
    }
  }

  void clearBill() {
    _billItems = [];
    notifyListeners();
  }

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    _shopName = prefs.getString('shopName') ?? 'My Shop';
    _taxPercent = prefs.getDouble('taxPercent') ?? 18.0;
    notifyListeners();
  }

  Future<void> saveSettings(String shopName, double taxPercent) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('shopName', shopName);
    await prefs.setDouble('taxPercent', taxPercent);
    _shopName = shopName;
    _taxPercent = taxPercent;
    notifyListeners();
  }
}

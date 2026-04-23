import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/product_model.dart';

class ProductCatalogService {
  static const String _catalogKey = 'productCatalog';

  Future<Map<String, ProductModel>> loadCatalog() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_catalogKey);
    if (raw == null || raw.isEmpty) {
      return {};
    }

    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return decoded.map(
      (barcode, value) => MapEntry(
        barcode,
        ProductModel.fromJson(value as Map<String, dynamic>),
      ),
    );
  }

  Future<ProductModel?> getProduct(String barcode) async {
    final catalog = await loadCatalog();
    return catalog[barcode];
  }

  Future<void> saveProduct(ProductModel product) async {
    final prefs = await SharedPreferences.getInstance();
    final catalog = await loadCatalog();

    catalog[product.barcode] = product.copyWith(quantity: 1);

    final encoded = jsonEncode(
      catalog.map((barcode, value) => MapEntry(barcode, value.toJson())),
    );
    await prefs.setString(_catalogKey, encoded);
  }
}

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class BarcodeApiService {
  static const String _baseUrl =
      'https://world.openfoodfacts.org/api/v0/product';

  Future<ProductModel?> fetchProduct(String barcode) async {
    try {
      final uri = Uri.parse('$_baseUrl/$barcode.json');
      final response = await http.get(uri).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        final status = data['status'] as int?;

        if (status == 1) {
          return ProductModel.fromOpenFoodFacts(data, barcode);
        }
        // status == 0 means product not found
        return null;
      }
      return null;
    } catch (e) {
      // Network error, timeout, etc.
      return null;
    }
  }
}

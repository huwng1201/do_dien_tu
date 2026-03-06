import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ApiService {
  // Thêm tham số category vào hàm
  Future<List<ProductModel>> fetchProducts(String category, {bool simulateError = false}) async {
    // Nối category vào đường dẫn API
    final String apiUrl = 'https://dummyjson.com/products/category/$category';

    try {
      if (simulateError) {
        await Future.delayed(const Duration(seconds: 1));
        throw Exception("Mất kết nối mạng (Lỗi giả lập).");
      }

      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> productsJson = data['products'];
        
        return productsJson.map((json) => ProductModel.fromJson(json)).toList();
      } else {
        throw Exception("Lỗi máy chủ: Mã ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Không thể tải dữ liệu: $e");
    }
  }
}
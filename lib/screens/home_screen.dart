import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/api_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  
  List<ProductModel> _products = [];
  bool _isLoading = true;
  String _errorMessage = '';
  bool _isSimulatingError = false;

  // 1. Khai báo danh sách các danh mục và danh mục mặc định
  final List<String> _categories = [
    'smartphones', 
    'laptops', 
    'tablets', 
    'mobile-accessories'
  ];
  String _selectedCategory = 'smartphones';

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      // 2. Truyền _selectedCategory vào hàm gọi API
      final data = await _apiService.fetchProducts(
        _selectedCategory, 
        simulateError: _isSimulatingError
      );
      
      setState(() {
        _products = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TH3 - Trịnh Khắc Hưng - 2351160526', style: TextStyle(fontSize: 16)),
        backgroundColor: Colors.blueAccent,
        actions: [
          // 3. NÚT DROPDOWN CHỌN DANH MỤC
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedCategory,
              dropdownColor: Colors.blueAccent, // Màu nền của menu xổ xuống
              icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              items: _categories.map((String category) {
                return DropdownMenuItem<String>(
                  value: category,
                  // Viết hoa chữ cái đầu cho đẹp
                  child: Text(category.toUpperCase()), 
                );
              }).toList(),
              onChanged: (String? newValue) {
                if (newValue != null && newValue != _selectedCategory) {
                  setState(() {
                    _selectedCategory = newValue;
                  });
                  _loadData(); // Gọi lại dữ liệu mạng ngay khi người dùng đổi danh mục
                }
              },
            ),
          ),
          
          // Nút bật/tắt test lỗi thu gọn thành Icon
          IconButton(
            icon: Icon(_isSimulatingError ? Icons.wifi_off : Icons.wifi),
            color: _isSimulatingError ? Colors.redAccent : Colors.white,
            tooltip: 'Bật/Tắt test lỗi',
            onPressed: () {
              setState(() {
                _isSimulatingError = !_isSimulatingError;
              });
              // Load lại ngay khi bật/tắt để thấy hiệu ứng
              if(_isSimulatingError) {
                _loadData(); 
              }
            },
          ),
          const SizedBox(width: 8), // Khoảng cách lề phải
        ],
      ),
      backgroundColor: Colors.grey[100],
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Colors.blueAccent),
            SizedBox(height: 16),
            Text('Đang tải dữ liệu...', style: TextStyle(color: Colors.blueAccent)),
          ],
        ),
      );
    } else if (_errorMessage.isNotEmpty) {
      return Center(
        child: Text(_errorMessage, style: TextStyle(color: Colors.red)),
      );
    } else {
      return ListView.builder(
        itemCount: _products.length,
        itemBuilder: (context, index) {
          final product = _products[index];
          return ListTile(
            title: Text(product.title),
            subtitle: Text('\$${product.price}'),
            leading: Image.network(product.thumbnail, width: 50, height: 50),
          );
        },
      );
    }
  }
}
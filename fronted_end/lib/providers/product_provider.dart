import 'package:flutter/material.dart';
import 'package:fronted_end/models/product.dart';
import 'package:fronted_end/services/product_services.dart';

class ProductProvider extends ChangeNotifier {
  final ProductServices _services = ProductServices();
  List<Product> _searchedProducts = [];
  List<Product> _allProducts = [];
  List<Product> _filteredProducts = [];
  String _selectedCategory = "All";
  bool _isSearched = false;

  List<Product> get products => _filteredProducts;
  List<Product> get searchedProducts => _searchedProducts;
  String get selectedCategory => _selectedCategory;
  bool _isLoading = false;
  String? _error;
  bool get isSearched =>  _isSearched;
  bool get isLoading => _isLoading;
  String? get error => _error;
  Future<void> fetchProducts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _allProducts = await _services.getProducts();
      _applyFilter();
    } catch (e) {
      _error = e.toString();
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> searchProduct(String key) async {
    _isSearched = true;
    _error = null;
    try {
      _searchedProducts = await _services.searchPhones(key);
    } catch (e) {
      _error = e.toString();
    }
    notifyListeners();
  }

  Future<void> refreshProducts() async {
    await fetchProducts();
  }

  void _applyFilter() {
    if (_selectedCategory == "All") {
      _filteredProducts = List.from(_allProducts);
    } else {
      _filteredProducts = _allProducts.where((product) {
        return product.brand.name == _selectedCategory;
      }).toList();
    }
  }

  void selectCategory(String category) {
    _selectedCategory = category;
    _applyFilter();
    notifyListeners();
  }
}

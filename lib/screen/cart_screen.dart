import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product_model.dart';
import '../services/cart_service.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final CartService _cartService = CartService();
  final List<ProductModel> _cartProduct = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCart();
  }
  
  void _loadCart() async {
    setState(() {
      _isLoading = true;
    });

    final prefs = await SharedPreferences.getInstance();
    final cartJsonStrings = prefs.getStringList('cartProductObjects') ?? [];
    
    _cartProduct.clear();

    for (var jsonString in cartJsonStrings) {
      final jsonMap = json.decode(jsonString);
      _cartProduct.add(ProductModel.fromJson(jsonMap));
    }
    
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cart', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _cartProduct.isEmpty
              ? const Center(
                  child: Text('Anda belum menambahkan Product ke Keranjang.', 
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  itemCount: _cartProduct.length,
                  itemBuilder: (context, index) {
                    final product = _cartProduct[index];
                    return ListTile(
                      leading: SizedBox(
                        width: 50,
                        height: 80,
                        child: Image.network(
                          product.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => 
                            const Icon(Icons.broken_image, size: 40),
                        ),
                      ),
                      title: Text(product.title),
                      subtitle: Text('Price: ${product.price.toStringAsFixed(2)}'),
                      
                      onTap: () {
                        Get.toNamed('/detail', arguments: product);
                      },
                    );
                  },
                ),
    );
  }
}
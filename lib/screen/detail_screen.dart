import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/product_model.dart';
import '../services/cart_service.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final ProductModel product = Get.arguments as ProductModel; 
  final CartService _cartService = CartService();
  bool isCart = false;

  @override
  void initState() {
    super.initState();
    _checkIfCart();
  }

  void _checkIfCart() async {
    final status = await _cartService.isCart(product.malId);
    setState(() {
      isCart = status;
    });
  }
  
  void _toggleCart() async {
    final status = await _cartService.toggleCart(product);
    setState(() {
      isCart = status;
    });

    // Beri feedback ke user
    Get.snackbar(
      isCart ? 'Ditambahkan' : 'Dihapus',
      isCart ? '${product.title} ditambahkan ke Keranjang.' : '${product.title} dihapus dari Keranjang.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: isCart ? Colors.green : Colors.red,
      colorText: Colors.white,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 0.0,
            floating: true,
            pinned: true,
            title: Text(
              product.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.bold),
            ),

            actions: [
              IconButton(
                icon: Icon(
                  isCart ? Icons.shopping_cart_sharp : Icons.shopping_cart_checkout,
                  color: isCart ? Colors.red : Colors.black,
                  size: 30,
                ),
                onPressed: _toggleCart,
              ),
              const SizedBox(width: 8),
            ],
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () => Get.back(),
            ),
          ),
          
          SliverList(
            delegate: SliverChildListDelegate(
              [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Gambar Product dengan aspect ratio sesuai API
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8.0),
                        child: Image.network(
                          product.imageUrl,
                          fit: BoxFit.cover,
                          height: 300,
                          errorBuilder: (context, error, stackTrace) => 
                            Container(
                              height: 300,
                              width: double.infinity,
                              color: Colors.grey[300],
                              child: const Icon(Icons.broken_image, size: 100),
                            ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      
                      // Nama Product
                      Text(
                        product.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 16),
                      
                      // Rating dengan Star
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 24),
                          const SizedBox(width: 8),
                          Text(
                            'Price: ${product.price.toStringAsFixed(2)}', 
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const Divider(height: 30),
                      
                      // Synopsis Section
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Description', 
                              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              product.desc, 
                              style: const TextStyle(fontSize: 16, height: 1.5),
                              textAlign: TextAlign.justify,
                            ),
                          ],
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
}
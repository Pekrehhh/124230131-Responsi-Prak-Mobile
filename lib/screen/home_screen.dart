import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/product_service.dart';
import '../models/product_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ProductService _ProductService = ProductService();
  Future<List<ProductModel>>? _topProductFuture;

  @override
  void initState() {
    super.initState();
    _topProductFuture = _ProductService.fetchProduct();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Top Product', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: FutureBuilder<List<ProductModel>>(
        future: _topProductFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Tidak ada data Product.'));
          }
          final ProductList = snapshot.data!;
          
          return ListView.builder(
            itemCount: ProductList.length,
            itemBuilder: (context, index) {
              final Product = ProductList[index];
              return ListTile(
                leading: SizedBox(
                  width: 50,
                  height: 80,
                  child: Image.network(
                    Product.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => 
                      const Icon(Icons.broken_image, size: 40),
                  ),
                ),
                title: Text(Product.title, 
                  maxLines: 2, 
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text('Price: ${Product.price.toStringAsFixed(2)}'),
                onTap: () {
                  Get.toNamed('/detail', arguments: Product); 
                },
              );
            },
          );
        },
      ),
    );
  }
}
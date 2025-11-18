class ProductModel {
  final int malId; // ID unik Product
  final String title;
  final double price;
  final String imageUrl;
  final String desc;

  ProductModel({
    required this.malId,
    required this.title,
    required this.price,
    required this.imageUrl,
    required this.desc,
  });

  // Factory method untuk membuat objek ProductModel dari JSON API
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    // Handle both API format and stored format
    String imageUrl = '';
    if (json['images'] != null) {
      // Format dari API
      imageUrl = json['images']?['jpg']?['image_url'] ?? '';
    } else if (json['image_url'] != null) {
      // Format dari stored data
      imageUrl = json['image_url'] as String;
    }
    
    return ProductModel(
      malId: json['mal_id'] as int,
      title: json['title'] as String,
      price: (json['price'] as num?)?.toDouble() ?? 0.0, // API Jikan menyimpan price sebagai dynamic/double/int
      imageUrl: imageUrl,
      desc: json['desc'] as String? ?? 'No desc available.',
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'mal_id': malId,
      'title': title,
      'price': price,
      'image_url': imageUrl,
      'desc': desc,
    };
  }
}
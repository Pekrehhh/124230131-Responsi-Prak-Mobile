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

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final idRaw = json['mal_id'] ?? json['id'];
    int parsedId;
    if (idRaw is int) {
      parsedId = idRaw;
    } else if (idRaw is String) {
      parsedId = int.tryParse(idRaw) ?? 0;
    } else {
      parsedId = 0;
    }

    final title = (json['title'] ?? json['name'] ?? '') as String;
    final price = (json['price'] as num?)?.toDouble() ?? (json['cost'] as num?)?.toDouble() ?? 0.0;
    
    String imageUrl = '';
    if (json['image'] != null) {
      imageUrl = json['image'] as String;
    } else if (json['images'] != null && json['images'] is Map) {
      try {
        imageUrl = (json['images'] as Map)['jpg']?['image_url'] ?? '';
      } catch (_) {
        imageUrl = '';
      }
    } else if (json['image_url'] != null) {
      imageUrl = json['image_url'] as String;
    }

    final desc = (json['description'] ?? json['desc'] ?? '') as String;

    return ProductModel(
      malId: parsedId,
      title: title,
      price: price,
      imageUrl: imageUrl,
      desc: desc.isNotEmpty ? desc : 'No desc available.',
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
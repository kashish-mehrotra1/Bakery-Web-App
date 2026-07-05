import 'dart:convert';

class Review {
  String id;
  String name;
  int rating;
  String productName;
  String comment;
  List<String> imageData; // base64 dataURLs
  String date;
  bool verifiedPurchase;
  int likes;
  bool featured;
  String category;
  bool isDeleted;

  Review({
    required this.id,
    required this.name,
    required this.rating,
    required this.productName,
    required this.comment,
    required this.imageData,
    required this.date,
    this.verifiedPurchase = false,
    this.likes = 0,
    this.featured = false,
    this.category = 'Cakes',
    this.isDeleted = false,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'rating': rating,
        'productName': productName,
        'comment': comment,
        'imageData': imageData,
        'date': date,
        'verifiedPurchase': verifiedPurchase,
        'likes': likes,
        'featured': featured,
        'category': category,
        'isDeleted': isDeleted,
      };

  static Review fromJson(Map<String, dynamic> j) => Review(
        id: j['id'] as String,
        name: j['name'] as String,
        rating: j['rating'] as int,
        productName: j['productName'] as String,
        comment: j['comment'] as String,
        imageData: (j['imageData'] as List<dynamic>).map((e) => e as String).toList(),
        date: j['date'] as String,
        verifiedPurchase: j['verifiedPurchase'] as bool? ?? false,
        likes: j['likes'] as int? ?? 0,
        featured: j['featured'] as bool? ?? false,
        category: j['category'] as String? ?? 'Cakes',
        isDeleted: j['isDeleted'] as bool? ?? false,
      );

  static List<Review> listFromJson(String raw) {
    final arr = json.decode(raw) as List<dynamic>;
    return arr.map((e) => Review.fromJson(e as Map<String, dynamic>)).toList();
  }

  static String listToJson(List<Review> list) => json.encode(list.map((r) => r.toJson()).toList());
}

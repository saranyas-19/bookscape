class Book {
  final int id;
  final String title;
  final String author;
  final String category;
  final double price;
  final double discount;
  final String imageUrl;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.price,
    required this.discount,
    required this.imageUrl,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'],
      title: json['title'],
      author: json['author'],
      category: json['category'],
      price: json['price'].toDouble(),
      discount: json['discount'].toDouble(),
      imageUrl: json['image_url'],
    );
  }
}

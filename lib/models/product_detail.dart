class ProductDetail {
  final String id;
  final String category;
  final String title;
  final String subtitle;
  final int price;
  final int mrp;
  final double rating;
  final List<String> images;
  final List<String> finishes;
  final List<String> sizes;
  final String description;

  const ProductDetail({
    required this.id,
    required this.category,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.mrp,
    required this.rating,
    required this.images,
    this.finishes = const [],
    this.sizes = const [],
    this.description = "",
  });
}

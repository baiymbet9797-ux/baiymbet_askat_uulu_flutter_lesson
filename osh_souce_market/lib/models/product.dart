class SauceProduct {
  final String id;
  String name;
  String category;
  int price;
  String volume;
  int perBox;
  bool inStock;

  SauceProduct({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.volume,
    required this.perBox,
    this.inStock = true,
  });
}

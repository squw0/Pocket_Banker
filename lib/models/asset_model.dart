class Asset {
  final String name;
  final String symbol;
  final double price;
  final double changePercent;
  final String imageUrl;
  final String? unit;

  Asset({
    required this.name,
    required this.symbol,
    required this.price,
    required this.changePercent,
    required this.imageUrl,
    this.unit,
  });

  factory Asset.fromJson(Map<String, dynamic> json) {
    return Asset(
      name: json['name'] ?? '',
      symbol: (json['symbol'] ?? '').toUpperCase(),
      price: (json['current_price'] ?? 0.0).toDouble(),
      changePercent: (json['price_change_percentage_24h'] ?? 0.0).toDouble(),
      imageUrl: json['image'] ?? '',
      unit: null,
    );
  }
}

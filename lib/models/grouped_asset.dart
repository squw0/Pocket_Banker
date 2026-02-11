class GroupedAsset {
  final String symbol;
  final String name;
  final String type;
  final String imageUrl;
  final double totalQuantity;
  final double avgPurchasePrice;
  final double currentPrice;

  GroupedAsset({
    required this.symbol,
    required this.name,
    required this.type,
    required this.imageUrl,
    required this.totalQuantity,
    required this.avgPurchasePrice,
    required this.currentPrice,
  });

  double get totalValue => totalQuantity * currentPrice;
}

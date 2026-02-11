class PortfolioAsset {
  final String id;
  final String assetName;
  final String assetSymbol;
  final String assetType;
  final DateTime purchaseDate;
  final double purchasePrice;
  final double quantity;
  final String? imageUrl;

  PortfolioAsset({
    required this.id,
    required this.assetName,
    required this.assetSymbol,
    required this.assetType,
    required this.purchaseDate,
    required this.purchasePrice,
    required this.quantity,
    this.imageUrl,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'assetName': assetName,
      'assetSymbol': assetSymbol,
      'assetType': assetType,
      'purchaseDate': purchaseDate.toIso8601String(),
      'purchasePrice': purchasePrice,
      'quantity': quantity,
      'imageUrl': imageUrl,
    };
  }

  factory PortfolioAsset.fromJson(Map<String, dynamic> json) {
    return PortfolioAsset(
      id: json['id'],
      assetName: json['assetName'],
      assetSymbol: json['assetSymbol'],
      assetType: json['assetType'],
      purchaseDate: DateTime.parse(json['purchaseDate']),
      purchasePrice: (json['purchasePrice'] as num).toDouble(),
      quantity: (json['quantity'] as num).toDouble(),
      imageUrl: json['imageUrl'],
    );
  }

  double calculateProfit(double currentPrice) {
    final currentValue = currentPrice * quantity;
    final investedValue = purchasePrice * quantity;
    return currentValue - investedValue;
  }

  double calculateProfitPercent(double currentPrice) {
    final profit = calculateProfit(currentPrice);
    return (profit / (purchasePrice * quantity)) * 100;
  }
}

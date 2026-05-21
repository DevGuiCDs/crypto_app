class CoinModel {
  final String name;
  final String symbol;
  final String image;
  final double price;
  final double change;

  CoinModel({
    required this.name,
    required this.symbol,
    required this.image,
    required this.price,
    required this.change,
  });

  factory CoinModel.fromJson(Map<String, dynamic> json) {
    return CoinModel(
      name: json['name'] ?? 'Sem nome',
      symbol: json['symbol'] ?? '',
      image: json['image'] ?? '',
      price: (json['current_price'] ?? 0).toDouble(),
      change: (json['price_change_percentage_24h'] ?? 0).toDouble(),
    );
  }
}

import 'package:flutter/material.dart';
import '../../../../shared/models/coin_model.dart';

class CoinDetailPage extends StatelessWidget {
  final CoinModel coin;

  const CoinDetailPage({super.key, required this.coin});

  @override
  Widget build(BuildContext context) {
    final positive = coin.change >= 0;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(coin.name),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Image.network(coin.image, width: 80),
            const SizedBox(height: 16),
            Text(
              coin.name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              coin.symbol.toUpperCase(),
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),
            Text(
              '\$${coin.price.toStringAsFixed(2)}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '${coin.change.toStringAsFixed(2)}%',
              style: TextStyle(
                color: positive ? Colors.green : Colors.red,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 30),
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Center(
                child: Text(
                  '📈 Gráfico da moeda',
                  style: TextStyle(color: Colors.white, fontSize: 22),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../shared/models/coin_model.dart';

class CoinGeckoService {
  Future<List<CoinModel>> fetchCoins() async {
    final url = Uri.parse(
      'https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      return data.map((json) => CoinModel.fromJson(json)).toList();
    } else {
      throw Exception('Erro ao carregar moedas');
    }
  }
}

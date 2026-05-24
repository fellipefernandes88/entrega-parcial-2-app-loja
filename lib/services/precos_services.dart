import 'dart:convert';
import 'package:http/http.dart' as http;

class PrecosServices {
  static const String _baseUrl = 'https://api.liliaborges.com.br/api';

  // busca todos os preços e retorna um Map: produto_id -> valor
  // se um produto tiver vários preços, fica com o primeiro encontrado
  Future<Map<int, double>> buscarPrecos(String token) async {
    final url = Uri.parse('$_baseUrl/precos');

    final response = await http.get(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    final Map<int, double> precos = {};

    if (response.statusCode >= 200 && response.statusCode < 300) {
      final List<dynamic> lista = jsonDecode(response.body);
      for (final item in lista) {
        final int produtoId = item['produto_id'] ?? 0;
        final double valor =
            double.tryParse(item['valor']?.toString() ?? '0') ?? 0;
        // só guarda o primeiro preço de cada produto
        precos.putIfAbsent(produtoId, () => valor);
      }
    }

    return precos;
  }
}
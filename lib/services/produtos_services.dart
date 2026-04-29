import 'dart:convert';
import 'dart:io';

import 'package:aula2_1/model/produto.dart';
import 'package:http/http.dart' as http;

class ProdutosServices {
  static const String _baseUrl = 'https://api.liliaborges.com.br/api';

  Future<List<Produto>> listarProdutos(String token) async {
    final url = Uri.parse('$_baseUrl/produtos');

    final response = await http.get(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );
    if (response.statusCode >= 200 && response.statusCode < 300) {
      final List<dynamic> produtos = jsonDecode(response.body);
      return produtos.map((item) => Produto.fromJson(item)).toList();
    }

    return [];
  }

  Future<Produto> buscarProduto(String token, int id) async {
    final url = Uri.parse('$_baseUrl/produtos/$id');

    final response = await http.get(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return Produto.fromJson(jsonDecode(response.body));
    }

    return Produto(nome: '', codigoBarras: '', categoriaId: 0);
  }

  //Adicionar código para cadastrar produto em ProdutoService()
  Future<String> cadastrarProduto(String token, Produto produto) async {
    final url = Uri.parse('$_baseUrl/produtos');
    final response = await http.post(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: jsonEncode(produto.toJson()),
    );
    print(response.body);
    print(response.statusCode);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return 'Produto cadastrado com sucesso';
    } else {
      return 'Erro ao cadastrar produto: ${response.statusCode} - ${response.body}';
    }
  }
}

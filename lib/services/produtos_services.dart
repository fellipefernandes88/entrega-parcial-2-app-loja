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
      print(response.body);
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

  // ================== PARTE ADICIONADA DA ATIVIDADE ==================
  Future<String> cadastrarProdutoComImagem({
    required String token,
    required Produto produto,
    File? imagemFile,
  }) async {
    try {
      final url = Uri.parse('$_baseUrl/produtos');
      var request = http.MultipartRequest('POST', url);

      request.headers.addAll({
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      });

      request.fields['nome'] = produto.nome;
      request.fields['descricao'] = produto.descricao ?? '';
      request.fields['categoria_id'] = produto.categoriaId.toString();
      request.fields['codigo_barras'] = produto.codigoBarras;
      request.fields['marca'] = produto.marca ?? '';
      request.fields['ativo'] = (produto.ativo ?? 1).toString();

      if (imagemFile != null) {
        var stream = http.ByteStream(imagemFile.openRead());
        var length = await imagemFile.length();
        var multipartFile = http.MultipartFile(
          'imagem',
          stream,
          length,
          filename: imagemFile.path.split('/').last,
        );
        request.files.add(multipartFile);
      }

      var response = await request.send();
      var responseBody = await response.stream.bytesToString();

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return 'Produto cadastrado com sucesso';
      } else {
        return 'Erro: ${response.statusCode} - $responseBody';
      }
    } catch (e) {
      return 'Erro ao cadastrar: $e';
    }
  }

  Future<String> atualizarProdutoComImagem({
    required String token,
    required int id,
    required Produto produto,
    File? imagemFile,
  }) async {
    try {
      final url = Uri.parse('$_baseUrl/produtos/$id');
      var request = http.MultipartRequest('POST', url);
      request.fields['_method'] = 'PUT';

      request.headers.addAll({
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      });

      request.fields['nome'] = produto.nome;
      request.fields['descricao'] = produto.descricao ?? '';
      request.fields['categoria_id'] = produto.categoriaId.toString();
      request.fields['codigo_barras'] = produto.codigoBarras;
      request.fields['marca'] = produto.marca ?? '';
      request.fields['ativo'] = (produto.ativo ?? 1).toString();

      if (imagemFile != null) {
        var stream = http.ByteStream(imagemFile.openRead());
        var length = await imagemFile.length();
        var multipartFile = http.MultipartFile(
          'imagem',
          stream,
          length,
          filename: imagemFile.path.split('/').last,
        );
        request.files.add(multipartFile);
      }

      var response = await request.send();
      var responseBody = await response.stream.bytesToString();

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return 'Produto atualizado com sucesso';
      } else {
        return 'Erro: ${response.statusCode} - $responseBody';
      }
    } catch (e) {
      return 'Erro ao atualizar: $e';
    }
  }

  // ================== PARTE ADICIONADA DA ATIVIDADE ==================
}

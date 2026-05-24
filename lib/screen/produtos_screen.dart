import 'package:aula2_1/screen/cadastro_produto.dart';
import 'package:flutter/material.dart';
import 'package:aula2_1/model/produto.dart';
import 'package:aula2_1/services/produtos_services.dart';
import 'package:aula2_1/services/precos_services.dart';
import 'package:aula2_1/services/session_service.dart';
import 'package:aula2_1/screen/produto_detalhe.dart';

class ProdutosScreen extends StatefulWidget {
  const ProdutosScreen({super.key});

  @override
  State<ProdutosScreen> createState() => _ProdutosScreenState();
}

class _ProdutosScreenState extends State<ProdutosScreen> {
  //===========================================
  final _service = ProdutosServices();
  final _precosService = PrecosServices();
  late Future<List<Produto>> _listaProdutos;
  final _pesquisa = TextEditingController();

  @override
  void initState() {
    super.initState();
    setState(() {
      if (_pesquisa.text.trim().isEmpty) {
        _listaProdutos = ListarProdutos();
      } else {
        _filtrarProdutos();
      }
    });
  }

  // busca os produtos e preenche o preço de cada um a partir da API de preços
  Future<List<Produto>> ListarProdutos() async {
    String token = await SessionService().obterToken();
    final produtos = await _service.listarProdutos(token);
    final precos = await _precosService.buscarPrecos(token);

    for (final produto in produtos) {
      produto.preco = precos[produto.id] ?? 0;
    }

    return produtos;
  }

  void _filtrarProdutos() {
    String busca = _pesquisa.text.trim().toLowerCase();
    setState(() {
      _listaProdutos = ListarProdutos().then(
        (p) => p.where((produto) {
          return produto.nome.toLowerCase().contains(busca) ||
              produto.marca.toLowerCase().contains(busca);
        }).toList(),
      );
    });
  }

  //===========================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Lista de produtos"),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(48),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: _pesquisa,
              onChanged: (valor) => _filtrarProdutos(),
              decoration: InputDecoration(
                hintText: 'Pesquisar',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
        ),
      ),
      //Definir onde ela será posicionada
      body: RefreshIndicator(
        onRefresh: () async {
          setState(() {
            _listaProdutos = ListarProdutos();
          });
        },
        child: FutureBuilder(
          future: _listaProdutos,
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return Center(child: CircularProgressIndicator());
            }
            final produtos = snapshot.data!;
            if (produtos.isEmpty) {
              return Center(child: Text("Não há produtos cadastrados"));
            }
            return ListView.builder(
              itemCount: produtos.length,
              itemBuilder: (contexto, index) {
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text(produtos[index].nome),
                    subtitle: Text(
                      '${produtos[index].descricao} - ${produtos[index].marca}',
                    ),
                    leading: CircleAvatar(
                      child: Icon(Icons.shopping_cart),
                    ), //esquerda
                    trailing: Text(
                      'R\$ ${produtos[index].preco.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ), //direita
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ProdutoDetalhe(produto: produtos[index]),
                        ),
                      );
                    },
                  ),
                );
              }, // itemBuilder
            );
          }, // builder
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => CadastroProduto()),
        ),
        child: Icon(Icons.add),
      ),
    ); // Scaffold
  }
}
import 'package:flutter/material.dart';
import 'package:aula2_1/model/produto.dart';
import 'package:aula2_1/model/item_carrinho.dart';
import 'package:aula2_1/screen/cadastro_produto.dart';
import 'package:aula2_1/services/carrinho_database.dart';

class ProdutoDetalhe extends StatelessWidget {
  final Produto produto;

  const ProdutoDetalhe({super.key, required this.produto});

  Widget _buildInfo(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.blue),
          SizedBox(width: 12),
          Text('$label: ', style: TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(value.isNotEmpty ? value : '-')),
        ],
      ),
    );
  }

  // adiciona o produto ao carrinho no banco local (Sqflite)
  Future<void> _comprar(BuildContext context) async {
    final item = ItemCarrinho(
      produtoId: produto.id,
      nome: produto.nome,
      preco: produto.preco,
    );

    await CarrinhoDatabase.instance.adicionarItem(item);

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${produto.nome} adicionado ao carrinho!'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(produto.nome),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CadastroProduto(produto: produto),
                ),
              );
            },
          ),
          IconButton(icon: Icon(Icons.delete), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Imagem do produto
            Center(
              child: produto.imagem.isNotEmpty
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        produto.imagem.startsWith('http')
                            ? produto.imagem
                            : 'https://api.liliaborges.com.br${produto.imagem}',
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 200,
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.image_not_supported,
                              size: 60,
                              color: Colors.grey,
                            ),
                          );
                        },
                      ),
                    )
                  : Container(
                      height: 200,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.shopping_cart,
                        size: 60,
                        color: Colors.grey,
                      ),
                    ),
            ),
            SizedBox(height: 16),
            // Card com informações
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      produto.nome,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Divider(),
                    // Preço do produto
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: [
                          Icon(Icons.attach_money,
                              size: 20, color: Colors.green),
                          SizedBox(width: 12),
                          Text('Preço: ',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          Text(
                            'R\$ ${produto.preco.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),
                    _buildInfo(
                      Icons.description,
                      'Descrição',
                      produto.descricao,
                    ),
                    _buildInfo(Icons.business, 'Marca', produto.marca),
                    _buildInfo(Icons.scale, 'Peso', produto.peso),
                    _buildInfo(
                      Icons.qr_code,
                      'Código de Barras',
                      produto.codigoBarras,
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Chip(
                          avatar: Icon(Icons.category, size: 18),
                          label: Text('Categoria ${produto.categoriaId}'),
                          backgroundColor: Colors.blue[50],
                        ),
                        SizedBox(width: 8),
                        Chip(
                          avatar: Icon(
                            produto.ativo == 1
                                ? Icons.check_circle
                                : Icons.cancel,
                            size: 18,
                            color: produto.ativo == 1
                                ? Colors.green
                                : Colors.red,
                          ),
                          label: Text(produto.ativo == 1 ? 'Ativo' : 'Inativo'),
                          backgroundColor: produto.ativo == 1
                              ? Colors.green[50]
                              : Colors.red[50],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            // Botão Comprar
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => _comprar(context),
                icon: Icon(Icons.add_shopping_cart),
                label: Text('Comprar'),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
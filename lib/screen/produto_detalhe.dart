import 'package:flutter/material.dart';
import 'package:aula2_1/model/produto.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(produto.nome),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(icon: Icon(Icons.edit), onPressed: () {}),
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
                        produto.imagem,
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
          ],
        ),
      ),
    );
  }
}

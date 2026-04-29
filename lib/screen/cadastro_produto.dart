import 'dart:io';

import 'package:aula2_1/model/produto.dart';
import 'package:aula2_1/screen/leitor_codigo_barras.dart';
import 'package:aula2_1/services/produtos_services.dart';
import 'package:aula2_1/services/session_service.dart';
import 'package:flutter/material.dart';
import 'package:aula2_1/widget/selector_imagem.dart';

class CadastroProduto extends StatefulWidget {
  const CadastroProduto({super.key});

  @override
  State<CadastroProduto> createState() => _CadastroProdutoState();
}

class _CadastroProdutoState extends State<CadastroProduto> {
  File? _imagemAtual;
  final _nomeController = TextEditingController();
  final _descricaoControler = TextEditingController();
  final _codigoBarrasControler = TextEditingController();

  @override
  void dispose() {
    _nomeController.dispose();
    _descricaoControler.dispose();
    _codigoBarrasControler.dispose();
    super.dispose();
  }

  final _service = ProdutosServices();

  // Variável para guardar a categoria selecionada no dropdown
  String _categoriaSelecionada = '1';

  //funcao para cadastrar produto (chamar a API)
  void _cadastrarProduto() async {
    String token = await SessionService().obterToken();
    int idCategoria = int.tryParse(_categoriaSelecionada) ?? 0;
    Produto produto = Produto(
      nome: _nomeController.text,
      codigoBarras: _codigoBarrasControler.text,
      categoriaId: idCategoria,
      descricao: _descricaoControler.text,
      imagem: _imagemAtual != null ? _imagemAtual!.path : '',
      ativo: 1,
    );

    final resultado = await _service.cadastrarProduto(token, produto);

    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(resultado)));
  }

  Future<void> _lerCodigoBarras() async {
    final String? resultado = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (context) => LeitorCodigoBarras()),
    );
    _codigoBarrasControler.text = resultado?.isNotEmpty == true
        ? resultado!
        : '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cadastrar Produto")),
      body: SingleChildScrollView(
        child: Form(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 16,
            children: [
              //Imagem
              SeletorImagem(
                imagemAtual: _imagemAtual,
                quandoImagemSelecionada: (img) {
                  setState(() {
                    _imagemAtual = img;
                  });
                },
              ),
              TextFormField(
                controller: _codigoBarrasControler,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  suffixIcon: TextButton(
                    onPressed: _lerCodigoBarras,
                    child: Icon(Icons.qr_code_scanner),
                  ),
                  labelText: 'Código de Barras',
                ),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 8),
              TextFormField(
                controller: _nomeController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  labelText: 'Titulo do produto',
                ),
                keyboardType: TextInputType.text,
              ),
              SizedBox(height: 8),
              TextFormField(
                controller: _descricaoControler,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  labelText: 'Descrição do produto',
                ),
                keyboardType: TextInputType.text,
              ),
              SizedBox(height: 8),
              DropdownButtonFormField(
                onChanged: (value) {
                  _categoriaSelecionada = value ?? '1';
                },
                items: [
                  DropdownMenuItem(value: '1', child: Text("Laticínios")),
                  DropdownMenuItem(value: '2', child: Text("chocolate")),
                  DropdownMenuItem(value: '3', child: Text("Mercearia")),
                  DropdownMenuItem(value: '4', child: Text("Açougue")),
                ],
                value: '1',
                decoration: InputDecoration(labelText: 'Categoria'),
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    _cadastrarProduto();
                  },
                  child: Text("Salvar"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'dart:io';

import 'package:aula2_1/model/produto.dart';
import 'package:aula2_1/screen/leitor_codigo_barras.dart';
import 'package:aula2_1/services/produtos_services.dart';
import 'package:aula2_1/services/session_service.dart';
import 'package:flutter/material.dart';
import 'package:aula2_1/widget/selector_imagem.dart';

// ================== PARTE ADICIONADA DA ATIVIDADE ==================
class CadastroProduto extends StatefulWidget {
  final Produto? produto;
  const CadastroProduto({super.key, this.produto});
  // ================== PARTE ADICIONADA DA ATIVIDADE ==================

  @override
  State<CadastroProduto> createState() => _CadastroProdutoState();
}

class _CadastroProdutoState extends State<CadastroProduto> {
  File? _imagemAtual;
  final _nomeController = TextEditingController();
  final _descricaoControler = TextEditingController();
  final _categoriaControler = TextEditingController();
  final _codigoBarrasControler = TextEditingController();

  // ================== PARTE ADICIONADA DA ATIVIDADE ==================
  final _marcaController = TextEditingController();
  int _status = 1;
  bool _carregando = false;
  String? _imagemExistente;
  final _formKey = GlobalKey<FormState>();
  // ================== PARTE ADICIONADA DA ATIVIDADE ==================

  // ================== PARTE ADICIONADA DA ATIVIDADE ==================
  @override
  void initState() {
    super.initState();
    if (widget.produto != null) {
      _nomeController.text = widget.produto!.nome;
      _descricaoControler.text = widget.produto!.descricao ?? '';
      _codigoBarrasControler.text = widget.produto!.codigoBarras;
      _marcaController.text = widget.produto!.marca ?? '';
      _imagemExistente = widget.produto!.imagem;
      _imagemAtual =
          widget.produto!.imagem != null && widget.produto!.imagem!.isNotEmpty
          ? File(widget.produto!.imagem!)
          : null;
      _categoriaSelecionada = widget.produto!.categoriaId.toString();
      _status = widget.produto!.ativo ?? 1;
    }
  }
  // ================== PARTE ADICIONADA DA ATIVIDADE ==================

  @override
  void dispose() {
    _nomeController.dispose();
    _descricaoControler.dispose();
    _categoriaControler.dispose();
    _codigoBarrasControler.dispose();

    // ================== PARTE ADICIONADA DA ATIVIDADE ==================
    _marcaController.dispose();
    // ================== PARTE ADICIONADA DA ATIVIDADE ==================

    super.dispose();
  }

  final _service = ProdutosServices();

  // Variável para guardar a categoria selecionada no dropdown
  String _categoriaSelecionada = '1';

  //funcao para cadastrar produto (chamar a API)

  // ================== PARTE ADICIONADA DA ATIVIDADE ==================
  void _cadastrarProduto() async {
    String token = await SessionService().obterToken();
    setState(() => _carregando = true);

    try {
      int idCategoria = int.tryParse(_categoriaSelecionada) ?? 0;
      Produto produto = Produto(
        nome: _nomeController.text,
        codigoBarras: _codigoBarrasControler.text,
        categoriaId: idCategoria,
        descricao: _descricaoControler.text,
        imagem: _imagemAtual != null ? _imagemAtual!.path : '',
        marca: _marcaController.text,
        ativo: _status,
      );

      String resultado;

      if (widget.produto == null) {
        resultado = await _service.cadastrarProdutoComImagem(
          token: token,
          produto: produto,
          imagemFile: _imagemAtual,
        );
      } else {
        resultado = await _service.atualizarProdutoComImagem(
          token: token,
          id: widget.produto!.id,
          produto: produto,
          imagemFile: _imagemAtual,
        );
      }

      setState(() => _carregando = false);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(resultado),
          backgroundColor: resultado.contains('sucesso')
              ? Colors.green
              : Colors.red,
        ),
      );

      if (resultado.contains('sucesso')) {
        Navigator.pop(context, true);
      }
    } catch (e) {
      setState(() => _carregando = false);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro: $e'), backgroundColor: Colors.red),
      );
    }
  }
  // ================== PARTE ADICIONADA DA ATIVIDADE ==================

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
    // ================== PARTE ADICIONADA DA ATIVIDADE ==================
    final bool isEdicao = widget.produto != null;
    final titulo = isEdicao ? 'Editar Produto' : 'Novo Produto';
    // ================== PARTE ADICIONADA DA ATIVIDADE ==================

    return Scaffold(
      // ================== PARTE ADICIONADA DA ATIVIDADE ==================
      appBar: AppBar(title: Text(titulo)),
      // ================== PARTE ADICIONADA DA ATIVIDADE ==================
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 16,
            children: [
              //Imagem
              SeletorImagem(
                imagemAtual: _imagemAtual,
                imagemExistente: _imagemExistente,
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
                  setState(() {
                    _categoriaSelecionada = value ?? '1';
                  });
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
              // ================== PARTE ADICIONADA DA ATIVIDADE ==================
              SizedBox(height: 8),
              TextFormField(
                controller: _marcaController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  labelText: 'Marca',
                ),
              ),
              SizedBox(height: 8),
              SwitchListTile(
                title: const Text('Produto Ativo'),
                value: _status == 1,
                onChanged: (value) {
                  setState(() => _status = value ? 1 : 0);
                },
              ),
              // ================== PARTE ADICIONADA DA ATIVIDADE ==================
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    _cadastrarProduto();
                  },
                  child: _carregando
                      ? const CircularProgressIndicator()
                      : Text(isEdicao ? 'Atualizar' : 'Cadastrar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

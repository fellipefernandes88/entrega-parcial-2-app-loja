import 'package:flutter/material.dart';

class Exibirdados extends StatefulWidget {
  String nome;
  String email;
  String senha;
  bool politica;
  bool termos;
  double slider;
  String opcao;

  Exibirdados({
    super.key,
    this.nome = "",
    this.email = "",
    this.senha = "",
    this.politica = false,
    this.termos = false,
    this.slider = 0,
    this.opcao = "",
  });

  @override
  State<Exibirdados> createState() => _ExibirdadosState();
}

class _ExibirdadosState extends State<Exibirdados> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Dados Recebidos",
          style: TextStyle(color: Colors.blue, fontSize: 24),
        ),
        backgroundColor: Colors.amber,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nome: ${widget.nome}'),
            Text('Email: ${widget.email}'),
            Text('Senha: ${widget.senha}'),
            Text(
              'Política de Privacidade: ${widget.politica ? "Aceita" : "Não aceita"}',
            ),
            Text('Termos: ${widget.termos ? "Aceito" : "Não aceito"}'),
            Text('Slider: ${widget.slider}'),
            Text('Opção: ${widget.opcao}'),
          ],
        ),
      ),
    );
  }
}

class Produto {
  final int id;
  final String nome;
  final String descricao;
  final int categoriaId;
  final String imagem;
  final String marca;
  final String peso;
  final String codigoBarras;
  final int ativo;
  double preco; // preço do produto (preenchido a partir da API de preços)

  Produto({
    required this.nome,
    required this.codigoBarras,
    required this.categoriaId,
    this.imagem = '',
    this.marca = '',
    this.peso = '',
    this.descricao = '',
    this.ativo = 1,
    this.id = 0,
    this.preco = 0,
  });

  factory Produto.fromJson(Map<String, dynamic> json) {
    return Produto(
      id: json['id'] ?? 0,
      nome: json['nome'] ?? '',
      categoriaId: json['categoria_id'] ?? 0,
      descricao: json['descricao'] ?? '',
      imagem: json['imagem'] ?? '',
      marca: json['marca'] ?? '',
      peso: json['peso'] ?? '',
      codigoBarras: json['codigo_barras'] ?? '',
      ativo: json['ativo'] ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nome': nome,
      'categoria_id': categoriaId,
      'descricao': descricao,
      'imagem': imagem,
      'marca': marca,
      'codigo_barras': codigoBarras,
      'ativo': ativo,
    };
  }
}
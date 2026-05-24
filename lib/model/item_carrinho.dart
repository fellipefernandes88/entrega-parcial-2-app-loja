class ItemCarrinho {
  final int id; // id da linha no banco (auto incremento)
  final int produtoId;
  final String nome;
  final double preco;
  final int quantidade;

  ItemCarrinho({
    this.id = 0,
    required this.produtoId,
    required this.nome,
    required this.preco,
    this.quantidade = 1,
  });

  // subtotal deste item (preço x quantidade)
  double get subtotal => preco * quantidade;

  // converte para Map (para salvar no Sqflite)
  Map<String, dynamic> toMap() {
    return {
      'produto_id': produtoId,
      'nome': nome,
      'preco': preco,
      'quantidade': quantidade,
    };
  }

  // cria um ItemCarrinho a partir de um Map (lido do Sqflite)
  factory ItemCarrinho.fromMap(Map<String, dynamic> map) {
    return ItemCarrinho(
      id: map['id'] ?? 0,
      produtoId: map['produto_id'] ?? 0,
      nome: map['nome'] ?? '',
      preco: (map['preco'] ?? 0).toDouble(),
      quantidade: map['quantidade'] ?? 1,
    );
  }
}
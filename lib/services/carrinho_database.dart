import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:aula2_1/model/item_carrinho.dart';

class CarrinhoDatabase {
  // padrão singleton: uma única instância do banco no app todo
  static final CarrinhoDatabase instance = CarrinhoDatabase._init();
  static Database? _database;

  CarrinhoDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('carrinho.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);

    return await openDatabase(path, version: 1, onCreate: _criarTabela);
  }

  // cria a tabela na primeira vez que o banco é aberto
  Future<void> _criarTabela(Database db, int version) async {
    await db.execute('''
      CREATE TABLE carrinho (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        produto_id INTEGER NOT NULL,
        nome TEXT NOT NULL,
        preco REAL NOT NULL,
        quantidade INTEGER NOT NULL
      )
    ''');
  }

  // adiciona um item ao carrinho
  // se o produto já estiver no carrinho, soma 1 na quantidade
  Future<void> adicionarItem(ItemCarrinho item) async {
    final db = await instance.database;

    final existentes = await db.query(
      'carrinho',
      where: 'produto_id = ?',
      whereArgs: [item.produtoId],
    );

    if (existentes.isNotEmpty) {
      final atual = ItemCarrinho.fromMap(existentes.first);
      await db.update(
        'carrinho',
        {'quantidade': atual.quantidade + 1},
        where: 'id = ?',
        whereArgs: [atual.id],
      );
    } else {
      await db.insert('carrinho', item.toMap());
    }
  }

  // retorna todos os itens do carrinho
  Future<List<ItemCarrinho>> listarItens() async {
    final db = await instance.database;
    final resultado = await db.query('carrinho');
    return resultado.map((map) => ItemCarrinho.fromMap(map)).toList();
  }

  // remove um item do carrinho pelo id da linha
  Future<void> removerItem(int id) async {
    final db = await instance.database;
    await db.delete('carrinho', where: 'id = ?', whereArgs: [id]);
  }

  // esvazia o carrinho todo
  Future<void> limparCarrinho() async {
    final db = await instance.database;
    await db.delete('carrinho');
  }
}
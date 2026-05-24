import 'package:flutter/material.dart';

class Produtos extends StatefulWidget {
  const Produtos({super.key});

  @override
  State<Produtos> createState() => _ProdutosState();
}

class _ProdutosState extends State<Produtos> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> _produtos = [
    {"nome": "Camiseta", "preco": 49.90, "icon": Icons.checkroom},
    {"nome": "Tênis", "preco": 199.90, "icon": Icons.directions_run},
    {"nome": "Mochila", "preco": 89.90, "icon": Icons.backpack},
    {"nome": "Relógio", "preco": 299.90, "icon": Icons.watch},
    {"nome": "Óculos", "preco": 159.90, "icon": Icons.visibility},
    {"nome": "Boné", "preco": 39.90, "icon": Icons.sports_baseball},
  ];

  final List<Map<String, dynamic>> _categorias = [
    {"nome": "Todos", "icon": Icons.grid_view},
    {"nome": "Roupas", "icon": Icons.checkroom},
    {"nome": "Calçados", "icon": Icons.directions_run},
    {"nome": "Acessórios", "icon": Icons.watch},
  ];

  int _categoriaSelecionada = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Produtos"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Categorias horizontais
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: _categorias.length,
              itemBuilder: (context, index) {
                final cat = _categorias[index];
                final selecionado = _categoriaSelecionada == index;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          cat["icon"],
                          size: 18,
                          color: selecionado ? Colors.white : Colors.blue,
                        ),
                        const SizedBox(width: 6),
                        Text(cat["nome"]),
                      ],
                    ),
                    selected: selecionado,
                    selectedColor: Colors.blue,
                    labelStyle: TextStyle(
                      color: selecionado ? Colors.white : Colors.black87,
                    ),
                    onSelected: (value) {
                      setState(() {
                        _categoriaSelecionada = index;
                      });
                    },
                  ),
                );
              },
            ),
          ),

          // Grid de produtos
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.85,
              ),
              itemCount: _produtos.length,
              itemBuilder: (context, index) {
                final produto = _produtos[index];
                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {},
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            color: Colors.blue.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            produto["icon"],
                            size: 40,
                            color: Colors.blue,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          produto["nome"],
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "R\$ ${produto["preco"].toStringAsFixed(2)}",
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.green[700],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      // Barra de navegação inferior
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Início"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Favoritos",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Perfil",
          ),
        ],
      ),
    );
  }
}

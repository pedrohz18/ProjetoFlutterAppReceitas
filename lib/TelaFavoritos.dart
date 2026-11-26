import 'package:flutter/material.dart';
import 'package:projetoflutterapp/TelaDetalhes.dart';
import 'package:projetoflutterapp/controllers/favoritos_controller.dart';
import 'package:projetoflutterapp/widgets/receita_card.dart';

class TelaFavoritos extends StatelessWidget {
  final VoidCallback onExplorar;

  const TelaFavoritos({super.key, required this.onExplorar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F6EF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F6EF),
        elevation: 0,
        scrolledUnderElevation: 0,
        title: const Text(
          'Favoritos',
          style: TextStyle(color: Colors.red, fontWeight: FontWeight.w900, fontSize: 26),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 24),
            color: Colors.grey.withOpacity(0.2),
            height: 1,
          ),
        ),
      ),
      body: ListenableBuilder(
        listenable: FavoritosController.instance,
        builder: (context, _) {
          final favoritos = FavoritosController.instance.favoritos;

          if (favoritos.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.favorite_border, color: Colors.red, size: 56),
                    const SizedBox(height: 16),
                    const Text(
                      'Nenhum favorito',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.red),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Marque uma receita como favorita para encontrá-la aqui.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 15, color: Colors.grey),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: onExplorar,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 54),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Explorar receitas',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView(
            padding: const EdgeInsets.all(24.0),
            children: [
              const Text(
                'Receitas salvas nesta sessão.',
                style: TextStyle(fontSize: 15, color: Colors.grey),
              ),
              const SizedBox(height: 4),
              const Text(
                'Toque no coração para remover.',
                style: TextStyle(fontSize: 13, color: Colors.grey),
              ),
              const SizedBox(height: 20),
              ...favoritos.map(
                    (receita) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: ReceitaCard(
                    receita: receita,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => TelaDetalhes(receita: receita)),
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
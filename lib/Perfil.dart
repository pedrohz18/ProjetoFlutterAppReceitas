import 'package:flutter/material.dart';
import 'package:projetoflutterapp/controllers/favoritos_controller.dart';

class Perfil extends StatelessWidget {
  const Perfil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F6EF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F6EF),
        elevation: 0,
        scrolledUnderElevation: 0,
        title: const Text(
          'Perfil',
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
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundColor: Color(0xFFEBE6D9),
                    child: Icon(Icons.person, size: 44, color: Color(0xFFD67B44)),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Eat Everything',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.red),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'App de receitas integrado à API DummyJSON',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 20),
                  ListenableBuilder(
                    listenable: FavoritosController.instance,
                    builder: (context, _) {
                      final total = FavoritosController.instance.favoritos.length;
                      return Text(
                        '$total ${total == 1 ? 'receita salva' : 'receitas salvas'} nesta sessão',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
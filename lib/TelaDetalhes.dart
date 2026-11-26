import 'package:flutter/material.dart';
import 'package:projetoflutterapp/controllers/favoritos_controller.dart';
import 'package:projetoflutterapp/models/receita.dart';

class TelaDetalhes extends StatelessWidget {
  final Receita receita;

  const TelaDetalhes({super.key, required this.receita});

  Widget _imagemFallback() {
    return Container(
      height: 220,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFEBE6D9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Center(
        child: Icon(Icons.restaurant, color: Color(0xFFD67B44), size: 64),
      ),
    );
  }

  Widget _infoBox(String valor, String rotulo) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(
              valor,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w900,
                color: Colors.red,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              rotulo,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F6EF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F6EF),
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.red),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Receita',
          style: TextStyle(color: Colors.red, fontWeight: FontWeight.w900, fontSize: 22),
        ),
        actions: [
          ListenableBuilder(
            listenable: FavoritosController.instance,
            builder: (context, _) {
              final salvo = FavoritosController.instance.ehFavorito(receita.id);
              return IconButton(
                icon: Icon(
                  salvo ? Icons.favorite : Icons.favorite_border,
                  color: Colors.red,
                ),
                onPressed: () {
                  FavoritosController.instance.alternarFavorito(receita);
                },
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: receita.image != null
                  ? Image.network(
                receita.image!,
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _imagemFallback(),
              )
                  : _imagemFallback(),
            ),
            const SizedBox(height: 20),
            Text(
              receita.name,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w900,
                color: Colors.red,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              [
                if (receita.difficulty != null) receita.difficulty!,
                receita.avaliacaoFormatada,
              ].join('  •  '),
              style: const TextStyle(fontSize: 15, color: Colors.grey, fontWeight: FontWeight.w600),
            ),
            if (receita.mealType.isNotEmpty) ...[
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: receita.mealType
                    .map(
                      (tipo) => Chip(
                    label: Text(tipo, style: const TextStyle(color: Colors.red, fontSize: 12)),
                    backgroundColor: Colors.white,
                    side: BorderSide(color: Colors.red.withOpacity(0.2)),
                  ),
                )
                    .toList(),
              ),
            ],
            const SizedBox(height: 20),

            // Cartões de resumo (Tempo, Porções, Favorito)
            Row(
              children: [
                _infoBox(receita.tempoFormatado, 'tempo total'),
                if (receita.servings != null) ...[
                  const SizedBox(width: 12),
                  _infoBox('${receita.servings}', 'porções'),
                ],
                const SizedBox(width: 12),
                Expanded(
                  child: ListenableBuilder(
                    listenable: FavoritosController.instance,
                    builder: (context, _) {
                      final salvo = FavoritosController.instance.ehFavorito(receita.id);
                      return InkWell(
                        onTap: () => FavoritosController.instance.alternarFavorito(receita),
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
                          decoration: BoxDecoration(
                            color: salvo ? Colors.red : Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              Text(
                                salvo ? 'Salva' : 'Salvar',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w900,
                                  color: salvo ? Colors.white : Colors.red,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'nos favoritos',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: salvo ? Colors.white70 : Colors.grey,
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

            const SizedBox(height: 32),
            const Text(
              'Ingredientes',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.red),
            ),
            const SizedBox(height: 12),
            if (receita.ingredients.isEmpty)
              const Text('Ingredientes não informados.', style: TextStyle(color: Colors.grey))
            else
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: receita.ingredients
                      .map(
                        (item) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('•  ', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                          Expanded(child: Text(item, style: const TextStyle(fontSize: 15))),
                        ],
                      ),
                    ),
                  )
                      .toList(),
                ),
              ),

            const SizedBox(height: 32),
            const Text(
              'Modo de preparo',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.red),
            ),
            const SizedBox(height: 12),
            if (receita.instructions.isEmpty)
              const Text('Instruções não informadas.', style: TextStyle(color: Colors.grey))
            else
              ...receita.instructions.asMap().entries.map((entry) {
                final passo = entry.key + 1;
                final texto = entry.value;
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 14,
                        backgroundColor: Colors.red,
                        child: Text(
                          '$passo',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(texto, style: const TextStyle(fontSize: 15, height: 1.4)),
                      ),
                    ],
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}
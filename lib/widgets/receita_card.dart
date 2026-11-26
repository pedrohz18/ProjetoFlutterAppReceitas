import 'package:flutter/material.dart';
import 'package:projetoflutterapp/controllers/favoritos_controller.dart';
import 'package:projetoflutterapp/models/receita.dart';

class ReceitaCard extends StatelessWidget {
  final Receita receita;
  final VoidCallback onTap;

  const ReceitaCard({
    super.key,
    required this.receita,
    required this.onTap,
  });

  Widget _imagemFallback() {
    return Container(
      width: 90,
      height: 90,
      decoration: BoxDecoration(
        color: const Color(0xFFEBE6D9),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Center(
        child: Icon(Icons.restaurant, color: Color(0xFFD67B44), size: 42),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final subtitulo = [
      receita.tempoFormatado,
      if (receita.difficulty != null) receita.difficulty!,
    ].join('  •  ');

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(12),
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
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: receita.image != null
                  ? Image.network(
                receita.image!,
                width: 90,
                height: 90,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _imagemFallback(),
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return _imagemFallback();
                },
              )
                  : _imagemFallback(),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    receita.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    subtitulo,
                    style: const TextStyle(fontSize: 13, color: Colors.red),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        receita.avaliacaoFormatada,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                      ListenableBuilder(
                        listenable: FavoritosController.instance,
                        builder: (context, _) {
                          final salvo = FavoritosController.instance.ehFavorito(receita.id);
                          return IconButton(
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            icon: Icon(
                              salvo ? Icons.favorite : Icons.favorite_border,
                              color: salvo ? Colors.red : Colors.grey,
                              size: 26,
                            ),
                            onPressed: () {
                              FavoritosController.instance.alternarFavorito(receita);
                            },
                          );
                        },
                      ),
                    ],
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
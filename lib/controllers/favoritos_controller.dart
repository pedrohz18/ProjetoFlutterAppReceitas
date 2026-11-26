import 'package:flutter/foundation.dart';
import 'package:projetoflutterapp/models/receita.dart';

class FavoritosController extends ChangeNotifier {
  FavoritosController._();
  static final FavoritosController instance = FavoritosController._();

  final List<Receita> _favoritos = [];

  List<Receita> get favoritos => List.unmodifiable(_favoritos);

  bool ehFavorito(int id) {
    return _favoritos.any((r) => r.id == id);
  }

  void alternarFavorito(Receita receita) {
    final index = _favoritos.indexWhere((r) => r.id == receita.id);
    if (index >= 0) {
      _favoritos.removeAt(index);
    } else {
      _favoritos.add(receita);
    }
    notifyListeners();
  }
}
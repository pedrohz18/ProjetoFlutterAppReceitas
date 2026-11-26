import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/receita.dart';

class ReceitaService {
  static const String _baseUrl = 'https://dummyjson.com/recipes';
  static const Duration _timeout = Duration(seconds: 15);

  static Future<List<Receita>> listarReceitas() async {
    final uri = Uri.parse(_baseUrl);
    return _executarRequisicao(uri);
  }

  static Future<List<Receita>> pesquisarReceitas(String termo) async {
    final termoLimpo = termo.trim();
    if (termoLimpo.isEmpty) {
      throw Exception('Digite um termo para pesquisar.');
    }

    final uri = Uri.parse('$_baseUrl/search').replace(
      queryParameters: {'q': termoLimpo},
    );
    return _executarRequisicao(uri);
  }

  static Future<List<Receita>> _executarRequisicao(Uri uri) async {
    try {
      final resposta = await http.get(uri).timeout(_timeout);

      if (resposta.statusCode != 200) {
        throw Exception(
          'Erro ao carregar receitas (código ${resposta.statusCode}).',
        );
      }

      final dynamic dados = jsonDecode(resposta.body);

      if (dados is! Map<String, dynamic> || dados['recipes'] is! List) {
        throw Exception('Formato de resposta inválido da API.');
      }

      final List<dynamic> lista = dados['recipes'];
      final List<Receita> receitas = [];

      for (final item in lista) {
        if (item is Map<String, dynamic>) {
          receitas.add(Receita.fromJson(item));
        }
      }

      return receitas;
    } on TimeoutException {
      throw Exception('Tempo limite esgotado. Verifique sua conexão.');
    } on FormatException {
      throw Exception('Não foi possível interpretar os dados recebidos.');
    } catch (e) {
      if (e is Exception) {
        rethrow;
      }
      throw Exception('Erro inesperado ao buscar receitas.');
    }
  }
}
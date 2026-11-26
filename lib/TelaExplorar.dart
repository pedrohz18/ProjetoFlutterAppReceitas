import 'package:flutter/material.dart';
import 'package:projetoflutterapp/TelaDetalhes.dart';
import 'package:projetoflutterapp/TelaPesquisa.dart';
import 'package:projetoflutterapp/models/receita.dart';
import 'package:projetoflutterapp/services/receita_service.dart';
import 'package:projetoflutterapp/widgets/receita_card.dart';

class TelaExplorar extends StatefulWidget {
  const TelaExplorar({super.key});

  @override
  State<TelaExplorar> createState() => _TelaExplorarState();
}

class _TelaExplorarState extends State<TelaExplorar> {
  List<Receita> _receitas = [];
  bool _carregando = false;
  String? _erro;

  @override
  void initState() {
    super.initState();
    _carregarReceitas();
  }

  Future<void> _carregarReceitas() async {
    if (_carregando) return; // Evita requisições duplicadas (RF06)
    setState(() {
      _carregando = true;
      _erro = null;
    });

    try {
      final dados = await ReceitaService.listarReceitas();
      if (!mounted) return;
      setState(() {
        _receitas = dados;
        _carregando = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _erro = e.toString().replaceFirst('Exception: ', '');
        _carregando = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F6EF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F6EF),
        elevation: 0,
        scrolledUnderElevation: 0,
        title: const Text(
          'Eat Everything',
          style: TextStyle(
            color: Colors.red,
            fontWeight: FontWeight.w900,
            fontSize: 26,
          ),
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
      body: _buildConteudo(),
    );
  }

  Widget _buildConteudo() {
    if (_carregando) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Colors.red),
            SizedBox(height: 16),
            Text(
              'Carregando receitas...',
              style: TextStyle(fontSize: 16, color: Colors.red, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      );
    }

    if (_erro != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 56),
              const SizedBox(height: 16),
              const Text(
                'Não foi possível carregar as receitas.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.red),
              ),
              const SizedBox(height: 8),
              Text(
                _erro!,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 15, color: Colors.grey),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _carregarReceitas,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 54),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                child: const Text(
                  'Tentar novamente',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return RefreshIndicator(
      color: Colors.red,
      onRefresh: _carregarReceitas,
      child: ListView(
        padding: const EdgeInsets.all(24.0),
        children: [
          const Text(
            'Home Receitas',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Colors.red),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TelaPesquisa()),
              );
            },
            icon: const Icon(Icons.search),
            label: const Text(
              'Buscar receitas',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 54),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 0,
            ),
          ),
          const SizedBox(height: 36),
          const Text(
            'Receitas Disponíveis',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.red),
          ),
          const SizedBox(height: 6),
          const Text(
            'Selecione uma receita para ver o preparo.',
            style: TextStyle(fontSize: 15, color: Colors.grey),
          ),
          const SizedBox(height: 20),
          if (_receitas.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Center(
                child: Text('Nenhuma receita disponível no momento.', style: TextStyle(color: Colors.grey)),
              ),
            )
          else
            ..._receitas.map(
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
      ),
    );
  }
}








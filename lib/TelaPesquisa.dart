import 'package:flutter/material.dart';
import 'package:projetoflutterapp/TelaDetalhes.dart';
import 'package:projetoflutterapp/models/receita.dart';
import 'package:projetoflutterapp/services/receita_service.dart';
import 'package:projetoflutterapp/widgets/receita_card.dart';

class TelaPesquisa extends StatefulWidget {
  const TelaPesquisa({super.key});

  @override
  State<TelaPesquisa> createState() => _TelaPesquisaState();
}

class _TelaPesquisaState extends State<TelaPesquisa> {
  final TextEditingController _pesquisaController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  String _termoBuscado = '';
  bool _carregando = false;
  bool _jaPesquisou = false;
  String? _erroValidacao;
  String? _erroRede;
  List<Receita> _resultados = [];

  Future<void> _realizarPesquisa() async {
    if (_carregando) return;
    final textoDigitado = _pesquisaController.text.trim();

    if (textoDigitado.isEmpty) {
      setState(() {
        _erroValidacao = 'Digite um nome para pesquisar (ex: Pizza).';
        _erroRede = null;
      });
      return;
    }

    FocusScope.of(context).unfocus();

    setState(() {
      _erroValidacao = null;
      _erroRede = null;
      _carregando = true;
      _termoBuscado = textoDigitado;
      _jaPesquisou = true;
    });

    try {
      final lista = await ReceitaService.pesquisarReceitas(textoDigitado);
      if (!mounted) return;
      setState(() {
        _resultados = lista;
        _carregando = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _erroRede = e.toString().replaceFirst('Exception: ', '');
        _resultados = [];
        _carregando = false;
      });
    }
  }

  void _limparPesquisa() {
    setState(() {
      _pesquisaController.clear();
      _erroValidacao = null;
      _erroRede = null;
      _jaPesquisou = false;
      _termoBuscado = '';
      _resultados = [];
    });
    _focusNode.requestFocus();
  }

  @override
  void dispose() {
    _pesquisaController.dispose();
    _focusNode.dispose();
    super.dispose();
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
          'Pesquisar receitas',
          style: TextStyle(color: Colors.red, fontWeight: FontWeight.w900, fontSize: 22),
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Nome da receita',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.red),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _pesquisaController,
              focusNode: _focusNode,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'Buscar pelo nome (ex: Margherita)',
                errorText: _erroValidacao,
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onSubmitted: (_) => _realizarPesquisa(),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _carregando ? null : _realizarPesquisa,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 54),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              child: _carregando
                  ? const SizedBox(
                height: 22,
                width: 22,
                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5),
              )
                  : const Text('Pesquisar', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 32),

            if (!_jaPesquisou && !_carregando)
              const Center(
                child: Padding(
                  padding: EdgeInsets.only(top: 24),
                  child: Text(
                    'Você pode buscar por parte do nome da receita.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 15, color: Colors.grey),
                  ),
                ),
              ),

            if (_erroRede != null) ...[
              Center(
                child: Column(
                  children: [
                    const Icon(Icons.wifi_off, color: Colors.red, size: 48),
                    const SizedBox(height: 12),
                    Text(
                      _erroRede!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 15, color: Colors.grey),
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton(
                      onPressed: _realizarPesquisa,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        side: const BorderSide(color: Colors.red, width: 1.5),
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Tentar novamente', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            ],

            if (_jaPesquisou && !_carregando && _erroRede == null && _resultados.isEmpty) ...[
              Center(
                child: Column(
                  children: [
                    const Icon(Icons.search_off, color: Colors.red, size: 52),
                    const SizedBox(height: 12),
                    const Text(
                      'Nenhum resultado',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.red),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Não encontramos receitas para "$_termoBuscado". Tente outro termo.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 15, color: Colors.grey),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _limparPesquisa,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                      child: const Text('Alterar pesquisa', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        side: const BorderSide(color: Colors.red, width: 1.5),
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Ver todas as receitas', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            ],

            if (_jaPesquisou && !_carregando && _resultados.isNotEmpty) ...[
              Text(
                'Resultados para "$_termoBuscado"',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.red),
              ),
              const SizedBox(height: 4),
              const Text(
                'Toque na receita para ver o preparo.',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 16),
              ..._resultados.map(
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
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: _limparPesquisa,
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red, width: 1.5),
                  minimumSize: const Size(double.infinity, 54),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text(
                  'Limpar pesquisa',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
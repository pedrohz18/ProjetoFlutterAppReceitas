import 'package:flutter/material.dart';
import 'package:projetoflutterapp/Perfil.dart';
import 'package:projetoflutterapp/TelaExplorar.dart';
import 'package:projetoflutterapp/TelaFavoritos.dart';

class Principal extends StatelessWidget {
  const Principal({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF7F6EF),
        useMaterial3: true,
      ),
      home: const NavegacaoPrincipal(),
    );
  }
}

class NavegacaoPrincipal extends StatefulWidget {
  const NavegacaoPrincipal({super.key});

  @override
  State<NavegacaoPrincipal> createState() => _NavegacaoPrincipalState();
}

class _NavegacaoPrincipalState extends State<NavegacaoPrincipal> {
  int _abaAtual = 0;

  void _irParaExplorar() {
    setState(() => _abaAtual = 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _abaAtual,
        children: [
          const TelaExplorar(),
          TelaFavoritos(onExplorar: _irParaExplorar),
          const Perfil(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFE2E9DB),
        selectedIndex: _abaAtual,
        onDestinationSelected: (index) => setState(() => _abaAtual = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.search, color: Colors.red),
            label: 'Explorar',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border, color: Colors.red),
            selectedIcon: Icon(Icons.favorite, color: Colors.red),
            label: 'Favoritos',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline, color: Colors.red),
            selectedIcon: Icon(Icons.person, color: Colors.red),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../models/boat.dart';
import 'create_boat_screen.dart';
import 'home_screen.dart';
import 'safe_harbor_screen.dart';

class MainNavigation extends StatefulWidget {
  final String nickname;

  const MainNavigation({
    super.key,
    required this.nickname,
  });

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int indiceAtual = 0;
  int _contadorAtualizacoes = 0;

  Future<void> _abrirCriarBarco() async {
    final novoBarco = await Navigator.push<Boat>(
      context,
      MaterialPageRoute<Boat>(
        builder: (context) => const CreateBoatScreen(),
      ),
    );

    if (!mounted) return;

    if (novoBarco != null) {
      setState(() {
        _contadorAtualizacoes++;
        indiceAtual = 0; // Volta para o Oceano e força o recarregamento da API
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('O teu barco foi lançado ao mar!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final paginas = [
      HomeScreen(key: ValueKey(_contadorAtualizacoes)),
      const SizedBox.shrink(), // Espaço reservado para o botão central
      SafeHarborScreen(nickname: widget.nickname),
    ];

    return Scaffold(
      body: paginas[indiceAtual],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF121829),
        selectedItemColor: Colors.amber.shade200,
        unselectedItemColor: Colors.white54,
        currentIndex: indiceAtual,
        onTap: (novoIndice) {
          if (novoIndice == 1) {
            _abrirCriarBarco();
            return;
          }
          setState(() {
            indiceAtual = novoIndice;
          });
        },
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: 'Oceano',
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.amber.shade200.withValues(alpha: 0.15),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.amber.shade200.withValues(alpha: 0.5),
                ),
              ),
              child: Icon(
                Icons.sailing,
                color: Colors.amber.shade200,
                size: 20,
              ),
            ),
            label: 'Criar Barco',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.anchor),
            label: 'Porto Seguro',
          ),
        ],
      ),
    );
  }
}
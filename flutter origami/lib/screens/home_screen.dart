import 'dart:async';
import 'package:flutter/material.dart';
import '../models/boat.dart';
import '../services/api_service.dart';
import '../widgets/boat_marker.dart';
import 'create_boat_screen.dart';

class ZonaPais {
  final String nome;
  final double leftFactor;
  final double topFactor;
  final double widthFactor;
  final double heightFactor;

  const ZonaPais({
    required this.nome,
    required this.leftFactor,
    required this.topFactor,
    required this.widthFactor,
    required this.heightFactor,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String humorHoje = 'Calmo';
  String? paisSelecionado;
  Timer? _timerSelecao;

  List<Boat> _barcos = [];
  bool _carregando = true;

  // Muda para false quando quiseres esconder os contornos de calibração
  final bool mostrarBoxesDebug = true;

  final List<ZonaPais> zonasPaises = const [
    ZonaPais(
      nome: 'Portugal',
      leftFactor: 0.20,
      topFactor: 0.79,
      widthFactor: 0.09,
      heightFactor: 0.11,
    ),
    ZonaPais(
      nome: 'Espanha',
      leftFactor: 0.29,
      topFactor: 0.76,
      widthFactor: 0.20,
      heightFactor: 0.15,
    ),
    ZonaPais(
      nome: 'França',
      leftFactor: 0.35,
      topFactor: 0.65,
      widthFactor: 0.24,
      heightFactor: 0.135,
    ),
    ZonaPais(
      nome: 'Itália',
      leftFactor: 0.60,
      topFactor: 0.74,
      widthFactor: 0.20,
      heightFactor: 0.18,
    ),
    ZonaPais(
      nome: 'Inglaterra',
      leftFactor: 0.31,
      topFactor: 0.50,
      widthFactor: 0.16,
      heightFactor: 0.14,
    ),
    ZonaPais(
      nome: 'Alemanha',
      leftFactor: 0.57,
      topFactor: 0.55,
      widthFactor: 0.18,
      heightFactor: 0.125,
    ),
    ZonaPais(
      nome: 'Noruega',
      leftFactor: 0.53,
      topFactor: 0.36,
      widthFactor: 0.16,
      heightFactor: 0.15,
    ),
    ZonaPais(
      nome: 'Suécia',
      leftFactor: 0.69,
      topFactor: 0.33,
      widthFactor: 0.16,
      heightFactor: 0.20,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _carregarBarcos();
  }

  Future<void> _carregarBarcos() async {
    try {
      final barcosApi = await ApiService.obterBarcos();
      if (!mounted) return;
      setState(() {
        _barcos = barcosApi;
        _carregando = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _carregando = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceFirst('Exception: ', '')),
        ),
      );
    }
  }

  void _selecionarPais(String nomePais) {
    _timerSelecao?.cancel();

    setState(() {
      paisSelecionado = nomePais;
    });

    _timerSelecao = Timer(const Duration(seconds: 5), () {
      if (mounted) {
        setState(() {
          paisSelecionado = null;
        });
      }
    });
  }

  @override
  void dispose() {
    _timerSelecao?.cancel();
    super.dispose();
  }

  Future<void> abrirCriarBarco() async {
    _timerSelecao?.cancel();

    final novoBarco = await Navigator.push<Boat>(
      context,
      MaterialPageRoute<Boat>(
        builder: (context) => CreateBoatScreen(
          paisInicial: paisSelecionado,
          barcosExistentes: _barcos,
        ),
      ),
    );

    if (!mounted) return;

    if (novoBarco != null) {
      setState(() {
        _barcos.add(novoBarco);
        paisSelecionado = null;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('O teu barco foi lançado ao mar!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final largura = constraints.maxWidth;
          final altura = constraints.maxHeight;

          return Stack(
            children: [
              // 1. Mapa da Europa
              Positioned.fill(
                child: ClipRect(
                  child: Transform.scale(
                    scale: 1.0,
                    alignment: const Alignment(-0.05, -0.1),
                    child: Image.asset(
                      'assets/images/mapa_europa.jpg',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),

              // 2. Boxes clicáveis para cada país
              for (final zona in zonasPaises)
                Positioned(
                  left: largura * zona.leftFactor,
                  top: altura * zona.topFactor,
                  width: largura * zona.widthFactor,
                  height: altura * zona.heightFactor,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _selecionarPais(zona.nome),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      decoration: BoxDecoration(
                        color: paisSelecionado == zona.nome
                            ? Colors.amber.withValues(alpha: 0.30)
                            : (mostrarBoxesDebug
                            ? Colors.cyan.withValues(alpha: 0.20)
                            : Colors.transparent),
                        border:
                        (paisSelecionado == zona.nome || mostrarBoxesDebug)
                            ? Border.all(
                          color: paisSelecionado == zona.nome
                              ? Colors.amber
                              : Colors.cyanAccent,
                          width: 1.5,
                        )
                            : null,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: mostrarBoxesDebug
                          ? Center(
                        child: Text(
                          zona.nome,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                          : null,
                    ),
                  ),
                ),

              // 3. Espírito guia canto superior esquerdo
              Positioned(
                top: 50,
                left: 20,
                child: CircleAvatar(
                  backgroundColor: Colors.white24,
                  child: IconButton(
                    icon: const Icon(Icons.pets, color: Colors.white),
                    onPressed: _carregarBarcos,
                  ),
                ),
              ),

              // 4. Indicador de carregamento inicial
              if (_carregando)
                const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),

              // 5. Barcos vindos do MySQL espalhados pelo mapa
              for (final boat in _barcos)
                Positioned(
                  top: boat.top,
                  left: boat.left,
                  child: BoatMarker(
                    boat: boat,
                    onAtualizar: _carregarBarcos,
                  ),
                ),

              // 6. Barra inferior (desaparece após 5 segundos)
              if (paisSelecionado != null)
                Positioned(
                  bottom: 16,
                  left: 20,
                  right: 20,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D1B2A).withValues(alpha: 0.92),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'País: $paisSelecionado',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: abrirCriarBarco,
                          icon: const Icon(Icons.sailing, size: 18),
                          label: const Text('Lançar barco'),
                        ),
                      ],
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
import 'dart:math';
import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/boat.dart';
import '../widgets/boat_marker.dart';

enum PassoCriacao {
  escrever,        // 1. write a new boat
  escolherEmocao,  // 2. set the tone
  escolherDestino, // 3. choose the destination
  escolherPais,    // 4. select a country
  perderProgresso, // 5. lose progress
  zarpar,          // 6. set sail
}

class OpcaoEmocao {
  final String nomeEn;
  final String nomePt;
  final Color cor;

  const OpcaoEmocao(this.nomeEn, this.nomePt, this.cor);
}

class CreateBoatScreen extends StatefulWidget {
  final String? paisInicial;

  const CreateBoatScreen({super.key, this.paisInicial});

  @override
  State<CreateBoatScreen> createState() => _CreateBoatScreenState();
}

class _CreateBoatScreenState extends State<CreateBoatScreen> {
  PassoCriacao _passoAtual = PassoCriacao.escrever;
  PassoCriacao _passoAnterior = PassoCriacao.escrever;

  final TextEditingController _textoController = TextEditingController();
  int _indiceEmocaoSelecionada = 3; // Calm por defeito
  int _indicePaisSelecionado = 0;

  // Cores do cartão de papel
  static const Color _azulMarinho = Color(0xFF00064C);
  static const Color _azulPlaceholder = Color(0x6600064C);
  static const Color _fundoBotao = Color(0x5E00064C);
  static const Color _textoBotao = Color(0xD3FFF7EE);

  // As 9 emoções do ecrã "set the tone"
  final List<OpcaoEmocao> _emocoes = const [
    OpcaoEmocao('Nostalgia', 'Nostalgia', Color(0xFFC88A65)),
    OpcaoEmocao('Healing', 'Cura', Color(0xFFA8BD88)),
    OpcaoEmocao('Hope', 'Esperança', Color(0xFFE5D27B)),
    OpcaoEmocao('Calm', 'Calma', Color(0xFF93BCC4)),
    OpcaoEmocao('Gratitude', 'Gratidão', Color(0xFFD69A9A)),
    OpcaoEmocao('Anger', 'Raiva', Color(0xFFC86D68)),
    OpcaoEmocao('Melancholy', 'Melancolia', Color(0xFF538392)),
    OpcaoEmocao('Grief', 'Luto', Color(0xFF636466)),
    OpcaoEmocao('Anxiety', 'Ansiedade', Color(0xFF8E7A93)),
  ];

  // Proporções idênticas às boxes do HomeScreen (leftFactor, topFactor, widthFactor, heightFactor)
  final Map<String, Rect> _limitesPaisesFatores = const {
    'Portugal': Rect.fromLTWH(0.20, 0.79, 0.09, 0.11),
    'Spain': Rect.fromLTWH(0.29, 0.76, 0.20, 0.15),
    'France': Rect.fromLTWH(0.35, 0.65, 0.24, 0.135),
    'Italy': Rect.fromLTWH(0.60, 0.74, 0.20, 0.18),
    'England': Rect.fromLTWH(0.31, 0.50, 0.16, 0.14),
    'Germany': Rect.fromLTWH(0.57, 0.55, 0.18, 0.125),
    'Norway': Rect.fromLTWH(0.53, 0.36, 0.16, 0.15),
    'Sweden': Rect.fromLTWH(0.69, 0.33, 0.16, 0.20),
  };

  // Zonas de mar aberto em proporções (0.0 a 1.0)
  final List<Rect> _zonasMarFatores = const [
    Rect.fromLTWH(0.06, 0.14, 0.55, 0.16), // Atlântico Norte / Norwegian Sea
    Rect.fromLTWH(0.20, 0.30, 0.30, 0.18), // Norwegian Basin
    Rect.fromLTWH(0.04, 0.54, 0.14, 0.34), // Atlântico (oeste de FR/ES/PT)
    Rect.fromLTWH(0.49, 0.80, 0.09, 0.07), // Mar Mediterrâneo
  ];

  List<String> get _listaPaises => _limitesPaisesFatores.keys.toList();

  Rect _converterParaPixels(
      Rect fatores, double larguraMapa, double alturaMapa) {
    return Rect.fromLTWH(
      larguraMapa * fatores.left,
      alturaMapa * fatores.top,
      larguraMapa * fatores.width,
      alturaMapa * fatores.height,
    );
  }

  Offset _calcularPosicaoLivre(Rect areaPais) {
    final random = Random();
    const double tamanhoBarco = 26.0;
    const double margemBorda = 2.0;
    const double distanciaMinima = 30.0;

    final double minX = areaPais.left + margemBorda;
    final double maxX = max(minX, areaPais.right - tamanhoBarco - margemBorda);
    final double minY = areaPais.top + margemBorda;
    final double maxY = max(minY, areaPais.bottom - tamanhoBarco - margemBorda);

    bool estaLivre(Offset candidato) {
      for (final barco in mockBoats) {
        final distancia = (Offset(barco.left, barco.top) - candidato).distance;
        if (distancia < distanciaMinima) {
          return false;
        }
      }
      return true;
    }

    for (int i = 0; i < 150; i++) {
      final x = minX + random.nextDouble() * (maxX - minX);
      final y = minY + random.nextDouble() * (maxY - minY);
      final candidato = Offset(x, y);

      if (estaLivre(candidato)) {
        return candidato;
      }
    }

    Offset melhorPosicao = Offset(minX, minY);
    double maiorDistancia = -1;

    for (double y = minY; y <= maxY; y += 4) {
      for (double x = minX; x <= maxX; x += 4) {
        final candidato = Offset(x, y);
        double menorDistAoVizinho = double.infinity;

        for (final barco in mockBoats) {
          final d = (Offset(barco.left, barco.top) - candidato).distance;
          if (d < menorDistAoVizinho) menorDistAoVizinho = d;
        }

        if (menorDistAoVizinho > maiorDistancia) {
          maiorDistancia = menorDistAoVizinho;
          melhorPosicao = candidato;
        }
      }
    }

    return melhorPosicao;
  }

  void _lancarBarco({
    required bool aleatorio,
    required double larguraMapa,
    required double alturaMapa,
  }) {
    final random = Random();

    final Rect fatoresDestino = aleatorio
        ? _zonasMarFatores[random.nextInt(_zonasMarFatores.length)]
        : _limitesPaisesFatores[_listaPaises[_indicePaisSelecionado]]!;

    final areaDestinoPixels =
    _converterParaPixels(fatoresDestino, larguraMapa, alturaMapa);
    final posicaoLivre = _calcularPosicaoLivre(areaDestinoPixels);
    final emocao = _emocoes[_indiceEmocaoSelecionada];

    final novoBarco = Boat(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      texto: _textoController.text.trim(),
      emocao: emocao.nomePt,
      data: 'Agora mesmo',
      cor: emocao.cor,
      top: posicaoLivre.dy,
      left: posicaoLivre.dx,
      meuBarco: true,
    );

    setState(() {
      _passoAtual = PassoCriacao.zarpar;
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pop(context, novoBarco);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    if (widget.paisInicial != null) {
      const mapaPtParaEn = {
        'Portugal': 'Portugal',
        'Espanha': 'Spain',
        'França': 'France',
        'Itália': 'Italy',
        'Inglaterra': 'England',
        'Alemanha': 'Germany',
        'Noruega': 'Norway',
        'Suécia': 'Sweden',
      };
      final nomeEn = mapaPtParaEn[widget.paisInicial] ?? widget.paisInicial;
      final idx = _listaPaises.indexOf(nomeEn!);
      if (idx != -1) _indicePaisSelecionado = idx;
    }
  }

  @override
  void dispose() {
    _textoController.dispose();
    super.dispose();
  }

  void _tentarSair() {
    if (_passoAtual == PassoCriacao.zarpar) return;

    if (_textoController.text.trim().isEmpty &&
        _passoAtual == PassoCriacao.escrever) {
      Navigator.pop(context);
      return;
    }

    if (_passoAtual != PassoCriacao.perderProgresso) {
      setState(() {
        _passoAnterior = _passoAtual;
        _passoAtual = PassoCriacao.perderProgresso;
      });
    }
  }

  TextStyle _estiloCourier({
    double size = 18,
    Color color = _azulMarinho,
    FontWeight weight = FontWeight.w400,
  }) {
    return TextStyle(
      fontFamily: 'Courier Prime',
      fontSize: size,
      color: color,
      fontWeight: weight,
    );
  }

  Widget _botaoPilula({
    required String texto,
    required VoidCallback onTap,
    double largura = 185,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: largura,
        height: 40,
        alignment: Alignment.center,
        decoration: ShapeDecoration(
          color: _fundoBotao,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        child: Text(
          texto,
          textAlign: TextAlign.center,
          style: _estiloCourier(size: 17, color: _textoBotao),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool cartaoGrande = _passoAtual == PassoCriacao.escrever ||
        _passoAtual == PassoCriacao.escolherEmocao ||
        _passoAtual == PassoCriacao.escolherPais;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) _tentarSair();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: LayoutBuilder(
          builder: (context, constraints) {
            final larguraMapa = constraints.maxWidth;
            final alturaMapa = constraints.maxHeight;

            return Stack(
              children: [
                // 1. Mesmo mapa e alinhamento do HomeScreen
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

                // 2. Barcos existentes visíveis no mapa por trás do cartão
                for (final boat in mockBoats)
                  Positioned(
                    top: boat.top,
                    left: boat.left,
                    child: IgnorePointer(
                      child: BoatMarker(
                        boat: boat,
                        onAtualizar: () {},
                      ),
                    ),
                  ),

                // 3. Mesmo espírito guia do HomeScreen
                Positioned(
                  top: 50,
                  left: 20,
                  child: CircleAvatar(
                    backgroundColor: Colors.white24,
                    child: IconButton(
                      icon: const Icon(Icons.pets, color: Colors.white),
                      onPressed: _tentarSair,
                    ),
                  ),
                ),

                // 4. Cartão Central
                Center(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: 314,
                    height: cartaoGrande ? 510 : 320,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 28,
                    ),
                    decoration: ShapeDecoration(
                      color: _passoAtual == PassoCriacao.zarpar
                          ? const Color(0xFF0A244D)
                          : const Color(0xFFE7D8C5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(44),
                      ),
                      shadows: const [
                        BoxShadow(
                          color: Color(0x66000000),
                          blurRadius: 30,
                          offset: Offset(0, 10),
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: _construirConteudoPasso(larguraMapa, alturaMapa),
                  ),
                ),
              ],
            );
          },
        ),
        // 5. Barra inferior com a mesma estética da app principal
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color(0xFF121829),
          selectedItemColor: Colors.amber.shade200,
          unselectedItemColor: Colors.white54,
          currentIndex: 1,
          onTap: (novoIndice) {
            if (novoIndice != 1) {
              _tentarSair();
            }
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
      ),
    );
  }

  Widget _construirConteudoPasso(double larguraMapa, double alturaMapa) {
    switch (_passoAtual) {
      case PassoCriacao.escrever:
        return Column(
          children: [
            Text(
              'Fold your\nthoughts into\nthis paper...',
              textAlign: TextAlign.center,
              style: _estiloCourier(size: 18, color: _azulPlaceholder),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: TextField(
                controller: _textoController,
                maxLines: null,
                expands: true,
                style: _estiloCourier(size: 17, color: _azulMarinho),
                cursorColor: _azulMarinho,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Write here...',
                  hintStyle: TextStyle(
                    fontFamily: 'Courier Prime',
                    color: _azulPlaceholder,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            _botaoPilula(
              texto: 'Fold',
              largura: 175,
              onTap: () {
                if (_textoController.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Escreve algo antes de dobrar o barco.'),
                    ),
                  );
                  return;
                }
                setState(() => _passoAtual = PassoCriacao.escolherEmocao);
              },
            ),
          ],
        );

      case PassoCriacao.escolherEmocao:
        return Column(
          children: [
            Text(
              "What's the\nemotion behind\nthis?",
              textAlign: TextAlign.center,
              style: _estiloCourier(size: 17, color: _azulPlaceholder),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _emocoes.length,
                separatorBuilder: (_, __) => const SizedBox(height: 7),
                itemBuilder: (context, index) {
                  final emocao = _emocoes[index];
                  final selecionada = _indiceEmocaoSelecionada == index;

                  return GestureDetector(
                    onTap: () => setState(() => _indiceEmocaoSelecionada = index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      height: 30,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: emocao.cor,
                        borderRadius: BorderRadius.circular(16),
                        border: selecionada
                            ? Border.all(color: _azulMarinho, width: 2)
                            : null,
                      ),
                      child: Text(
                        emocao.nomeEn,
                        style: _estiloCourier(
                          size: 14,
                          color: _textoBotao,
                          weight:
                          selecionada ? FontWeight.bold : FontWeight.w400,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            _botaoPilula(
              texto: 'Pick a Path',
              onTap: () =>
                  setState(() => _passoAtual = PassoCriacao.escolherDestino),
            ),
          ],
        );

      case PassoCriacao.escolherDestino:
        return Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              'Where should it\ngo?',
              textAlign: TextAlign.center,
              style: _estiloCourier(size: 18, color: _azulPlaceholder),
            ),
            _botaoPilula(
              texto: 'Chart a Course',
              largura: 210,
              onTap: () =>
                  setState(() => _passoAtual = PassoCriacao.escolherPais),
            ),
            _botaoPilula(
              texto: 'Let It Drift',
              largura: 210,
              onTap: () => _lancarBarco(
                aleatorio: true,
                larguraMapa: larguraMapa,
                alturaMapa: alturaMapa,
              ),
            ),
          ],
        );

      case PassoCriacao.escolherPais:
        return Column(
          children: [
            Text(
              'Select your\ndestination:',
              textAlign: TextAlign.center,
              style: _estiloCourier(size: 18, color: _azulPlaceholder),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListWheelScrollView.useDelegate(
                  itemExtent: 34,
                  perspective: 0.003,
                  physics: const FixedExtentScrollPhysics(),
                  controller: FixedExtentScrollController(
                    initialItem: _indicePaisSelecionado,
                  ),
                  onSelectedItemChanged: (index) {
                    setState(() => _indicePaisSelecionado = index);
                  },
                  childDelegate: ListWheelChildBuilderDelegate(
                    childCount: _listaPaises.length,
                    builder: (context, index) {
                      final selecionado = index == _indicePaisSelecionado;
                      return Center(
                        child: Text(
                          _listaPaises[index],
                          style: _estiloCourier(
                            size: selecionado ? 18 : 15,
                            color: selecionado
                                ? const Color(0xFF1557B0)
                                : _azulMarinho.withValues(alpha: 0.75),
                            weight: selecionado
                                ? FontWeight.bold
                                : FontWeight.w400,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            _botaoPilula(
              texto: 'Set Sail',
              largura: 175,
              onTap: () => _lancarBarco(
                aleatorio: false,
                larguraMapa: larguraMapa,
                alturaMapa: alturaMapa,
              ),
            ),
          ],
        );

      case PassoCriacao.perderProgresso:
        return Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              'Are you sure\nyou want to\nlose your\nprogress?',
              textAlign: TextAlign.center,
              style: _estiloCourier(size: 17, color: _azulPlaceholder),
            ),
            _botaoPilula(
              texto: 'No',
              largura: 175,
              onTap: () => setState(() => _passoAtual = _passoAnterior),
            ),
            _botaoPilula(
              texto: 'Yes',
              largura: 175,
              onTap: () => Navigator.pop(context),
            ),
          ],
        );

      case PassoCriacao.zarpar:
        return Center(
          child: Text(
            'Your boat\nis now\ndrifting...',
            textAlign: TextAlign.center,
            style: _estiloCourier(size: 19, color: Colors.white),
          ),
        );
    }
  }
}
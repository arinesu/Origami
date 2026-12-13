import 'dart:math';
import 'package:flutter/material.dart';
import '../models/boat.dart';
import '../services/api_service.dart';
import '../widgets/boat_marker.dart';

enum PassoCriacao {
  escrever,        // 1. escrever um novo barco
  escolherEmocao,  // 2. definir a emoção
  escolherDestino, // 3. escolher o destino
  escolherPais,    // 4. selecionar um país
  perderProgresso, // 5. perder progresso
  zarpar,          // 6. zarpar
}

class OpcaoEmocao {
  final String nomeEn;
  final String nomePt;
  final Color cor;

  const OpcaoEmocao(this.nomeEn, this.nomePt, this.cor);
}

class CreateBoatScreen extends StatefulWidget {
  final String? paisInicial;
  final List<Boat> barcosExistentes;

  const CreateBoatScreen({
    super.key,
    this.paisInicial,
    this.barcosExistentes = const [],
  });

  @override
  State<CreateBoatScreen> createState() => _CreateBoatScreenState();
}

class _CreateBoatScreenState extends State<CreateBoatScreen> {
  PassoCriacao _passoAtual = PassoCriacao.escrever;
  PassoCriacao _passoAnterior = PassoCriacao.escrever;

  final TextEditingController _textoController = TextEditingController();
  int _indiceEmocaoSelecionada = 3; // Calma por defeito
  int _indicePaisSelecionado = 0;

  List<Boat> _barcosNoMapa = [];
  bool _aEnviar = false;

  static const Color _azulMarinho = Color(0xFF00064C);
  static const Color _azulPlaceholder = Color(0x6600064C);
  static const Color _fundoBotao = Color(0x5E00064C);
  static const Color _textoBotao = Color(0xD3FFF7EE);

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

  // Chaves mantidas para corresponder aos limites/API existentes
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

  static const Map<String, String> _nomesPaisesPt = {
    'Portugal': 'Portugal',
    'Spain': 'Espanha',
    'France': 'França',
    'Italy': 'Itália',
    'England': 'Inglaterra',
    'Germany': 'Alemanha',
    'Norway': 'Noruega',
    'Sweden': 'Suécia',
  };

  final List<Rect> _zonasMarFatores = const [
    Rect.fromLTWH(0.06, 0.14, 0.55, 0.16),
    Rect.fromLTWH(0.20, 0.30, 0.30, 0.18),
    Rect.fromLTWH(0.04, 0.54, 0.14, 0.34),
    Rect.fromLTWH(0.49, 0.80, 0.09, 0.07),
  ];

  List<String> get _listaPaises => _limitesPaisesFatores.keys.toList();

  @override
  void initState() {
    super.initState();
    _barcosNoMapa = List<Boat>.from(widget.barcosExistentes);

    if (_barcosNoMapa.isEmpty) {
      _carregarBarcosExistentes();
    }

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
      final nomeChave = mapaPtParaEn[widget.paisInicial] ?? widget.paisInicial;
      final idx = _listaPaises.indexOf(nomeChave!);
      if (idx != -1) _indicePaisSelecionado = idx;
    }
  }

  Future<void> _carregarBarcosExistentes() async {
    try {
      final barcos = await ApiService.obterBarcos();
      if (mounted) {
        setState(() => _barcosNoMapa = barcos);
      }
    } catch (_) {
      // Se falhar silenciosamente, usa lista vazia sem bloquear a criação
    }
  }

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
      for (final barco in _barcosNoMapa) {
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

        for (final barco in _barcosNoMapa) {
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

  Future<void> _lancarBarco({
    required bool aleatorio,
    required double larguraMapa,
    required double alturaMapa,
  }) async {
    if (_aEnviar) return;

    final random = Random();
    final passoAnterior = _passoAtual;

    final Rect fatoresDestino = aleatorio
        ? _zonasMarFatores[random.nextInt(_zonasMarFatores.length)]
        : _limitesPaisesFatores[_listaPaises[_indicePaisSelecionado]]!;

    final areaDestinoPixels =
    _converterParaPixels(fatoresDestino, larguraMapa, alturaMapa);
    final posicaoLivre = _calcularPosicaoLivre(areaDestinoPixels);
    final emocao = _emocoes[_indiceEmocaoSelecionada];

    setState(() {
      _aEnviar = true;
      _passoAtual = PassoCriacao.zarpar;
    });

    try {
      final novoBarco = await ApiService.criarBarco(
        texto: _textoController.text.trim(),
        emocao: emocao.nomePt,
        cor: emocao.cor,
        top: posicaoLivre.dy,
        left: posicaoLivre.dx,
      );

      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        Navigator.pop(context, novoBarco);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _aEnviar = false;
        _passoAtual = passoAnterior;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceFirst('Exception: ', '')),
          backgroundColor: Colors.red.shade700,
        ),
      );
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
                for (final boat in _barcosNoMapa)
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
              'Dobra os teus\npensamentos\nneste papel...',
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
                  hintText: 'Escreve aqui...',
                  hintStyle: TextStyle(
                    fontFamily: 'Courier Prime',
                    color: _azulPlaceholder,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            _botaoPilula(
              texto: 'Dobrar',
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
              'Qual é a\nemoção por trás\ndisto?',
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
                        emocao.nomePt,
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
              texto: 'Escolher Rumo',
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
              'Para onde deve\nir?',
              textAlign: TextAlign.center,
              style: _estiloCourier(size: 18, color: _azulPlaceholder),
            ),
            _botaoPilula(
              texto: 'Traçar Rota',
              largura: 210,
              onTap: () =>
                  setState(() => _passoAtual = PassoCriacao.escolherPais),
            ),
            _botaoPilula(
              texto: 'Deixar à Deriva',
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
              'Seleciona o teu\ndestino:',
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
                      final chavePais = _listaPaises[index];
                      final nomePt = _nomesPaisesPt[chavePais] ?? chavePais;
                      final selecionado = index == _indicePaisSelecionado;
                      return Center(
                        child: Text(
                          nomePt,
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
              texto: 'Zarpar',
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
              'Tens a certeza\nde que queres\nperder o teu\nprogresso?',
              textAlign: TextAlign.center,
              style: _estiloCourier(size: 17, color: _azulPlaceholder),
            ),
            _botaoPilula(
              texto: 'Não',
              largura: 175,
              onTap: () => setState(() => _passoAtual = _passoAnterior),
            ),
            _botaoPilula(
              texto: 'Sim',
              largura: 175,
              onTap: () => Navigator.pop(context),
            ),
          ],
        );

      case PassoCriacao.zarpar:
        return Center(
          child: Text(
            'O teu barco\nestá agora\nà deriva...',
            textAlign: TextAlign.center,
            style: _estiloCourier(size: 19, color: Colors.white),
          ),
        );
    }
  }
}
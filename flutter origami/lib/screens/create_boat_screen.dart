import 'dart:math';
import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/boat.dart';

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

  // Cores do Figma extraídas do teu snippet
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

  // Área (left, top, width, height) de cada país no mapa
  final Map<String, Rect> _limitesPaises = const {
    'Portugal': Rect.fromLTWH(82, 625, 34, 92),
    'Spain': Rect.fromLTWH(120, 608, 76, 115),
    'France': Rect.fromLTWH(142, 520, 94, 105),
    'Italy': Rect.fromLTWH(242, 592, 76, 140),
    'England': Rect.fromLTWH(126, 402, 60, 108),
    'Germany': Rect.fromLTWH(230, 442, 68, 96),
    'Norway': Rect.fromLTWH(214, 290, 60, 116),
    'Sweden': Rect.fromLTWH(278, 266, 60, 156),
  };

  List<String> get _listaPaises => _limitesPaises.keys.toList();

  // Zonas de mar aberto calibradas para o mapa_europa.jpg
  final List<Rect> _zonasMar = const [
    Rect.fromLTWH(25, 115, 220, 125), // Atlântico Norte / Norwegian Sea (topo)
    Rect.fromLTWH(85, 240, 120, 145), // Norwegian Basin (entre a Islândia e a Noruega)
    Rect.fromLTWH(16, 430, 56, 280),  // Oceano Atlântico (a oeste de França, Espanha e Portugal)
    Rect.fromLTWH(198, 635, 38, 55),  // Mar Mediterrâneo (entre Espanha/França e Itália)
  ];


  Offset _calcularPosicaoLivre(Rect areaPais) {
    final random = Random();
    const double tamanhoBarco = 26.0;
    const double distanciaMinima = 32.0; // Garante espaço visível entre os círculos

    final double minX = areaPais.left;
    final double maxX = max(areaPais.left, areaPais.right - tamanhoBarco);
    final double minY = areaPais.top;
    final double maxY = max(areaPais.top, areaPais.bottom - tamanhoBarco);

    bool estaLivre(Offset candidato) {
      for (final barco in mockBoats) {
        final distancia = (Offset(barco.left, barco.top) - candidato).distance;
        if (distancia < distanciaMinima) {
          return false;
        }
      }
      return true;
    }

    // 1. Tenta encontrar uma posição aleatória afastada dos barcos existentes
    for (int i = 0; i < 150; i++) {
      final x = minX + random.nextDouble() * (maxX - minX);
      final y = minY + random.nextDouble() * (maxY - minY);
      final candidato = Offset(x, y);

      if (estaLivre(candidato)) {
        return candidato;
      }
    }

    // 2. Se o país já tiver vários barcos, escolhe o ponto mais afastado possível dentro da caixa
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

  void _lancarBarco({required bool aleatorio}) {
    final random = Random();

    // Se for aleatório (Let It Drift), escolhe uma zona de mar; caso contrário, usa o país escolhido
    final Rect areaDestino = aleatorio
        ? _zonasMar[random.nextInt(_zonasMar.length)]
        : _limitesPaises[_listaPaises[_indicePaisSelecionado]]!;

    final posicaoLivre = _calcularPosicaoLivre(areaDestino);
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
      final idx = _listaPaises.indexOf(widget.paisInicial!);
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

    // Se ainda não escreveu nada, sai logo sem perguntar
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
        body: Stack(
          children: [
            // 1. Fundo do mapa
            Positioned.fill(
              child: Image.asset(
                'assets/images/mapa_europa.jpg',
                fit: BoxFit.cover,
              ),
            ),

            // 2. Ícone superior esquerdo (tocar aqui ou fora do cartão abre "Lose Progress")
            Positioned(
              top: 40,
              left: 16,
              child: GestureDetector(
                onTap: _tentarSair,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD9D9D9).withValues(alpha: 0.65),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.pets, color: _azulMarinho, size: 28),
                ),
              ),
            ),

            // 3. Cartão Central (transforma-se nos 6 passos)
            Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: 314,
                height: cartaoGrande ? 530 : 320,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                decoration: ShapeDecoration(
                  // Quando exportares a imagem do papel do Figma, troca a cor por DecorationImage:
                  // image: const DecorationImage(image: AssetImage('assets/images/papel_amassado.png'), fit: BoxFit.cover),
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
                child: _construirConteudoPasso(),
              ),
            ),

            // 4. Barra inferior translúcida (igual ao Figma)
            Positioned(
              left: 16,
              right: 16,
              bottom: 24,
              child: Container(
                height: 72,
                decoration: ShapeDecoration(
                  color: Colors.white.withValues(alpha: 0.50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(31),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.sailing, color: _azulMarinho, size: 32),
                      onPressed: _tentarSair,
                    ),
                    IconButton(
                      icon: const Icon(Icons.explore_outlined, color: _azulMarinho, size: 32),
                      onPressed: _tentarSair,
                    ),
                    IconButton(
                      icon: const Icon(Icons.anchor, color: _azulMarinho, size: 30),
                      onPressed: _tentarSair,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _construirConteudoPasso() {
    switch (_passoAtual) {
    // PASSO 1: write a new boat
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
                    const SnackBar(content: Text('Escreve algo antes de dobrar o barco.')),
                  );
                  return;
                }
                setState(() => _passoAtual = PassoCriacao.escolherEmocao);
              },
            ),
          ],
        );

    // PASSO 2: set the tone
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
                          weight: selecionada ? FontWeight.bold : FontWeight.w400,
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
              onTap: () => setState(() => _passoAtual = PassoCriacao.escolherDestino),
            ),
          ],
        );

    // PASSO 3: choose the destination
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
              onTap: () => setState(() => _passoAtual = PassoCriacao.escolherPais),
            ),
            _botaoPilula(
              texto: 'Let It Drift',
              largura: 210,
              onTap: () => _lancarBarco(aleatorio: true),
            ),
          ],
        );

    // PASSO 4: select a country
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
                            weight: selecionado ? FontWeight.bold : FontWeight.w400,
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
              onTap: () => _lancarBarco(aleatorio: false),
            ),
          ],
        );

    // PASSO 5: lose progress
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

    // PASSO 6: set sail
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
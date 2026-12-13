import 'package:flutter/material.dart';
import '../models/boat.dart';
import '../models/porto_seguro.dart';
import '../services/api_service.dart';
import '../widgets/boat_card.dart';
import 'boat_detail_screen.dart';

class SafeHarborScreen extends StatefulWidget {
  final String nickname;

  const SafeHarborScreen({
    super.key,
    required this.nickname,
  });

  @override
  State<SafeHarborScreen> createState() => _SafeHarborScreenState();
}

class _SafeHarborScreenState extends State<SafeHarborScreen> {
  int abaSelecionada = 0;
  PortoSeguroData? _dadosPorto;
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _carregarPortoSeguro();
  }

  Future<void> _carregarPortoSeguro() async {
    setState(() => _carregando = true);

    try {
      final dados = await ApiService.obterPortoSeguro();
      if (!mounted) return;
      setState(() {
        _dadosPorto = dados;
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

  List<Boat> obterListaAtual() {
    if (_dadosPorto == null) return [];

    if (abaSelecionada == 0) {
      return _dadosPorto!.guardados;
    } else if (abaSelecionada == 1) {
      return _dadosPorto!.meusBarcos;
    } else {
      return _dadosPorto!.arquivados;
    }
  }

  @override
  Widget build(BuildContext context) {
    final listaApresentada = obterListaAtual();
    final nomeExibido =
        ApiService.utilizadorAtual?.nickname ?? widget.nickname;

    return Scaffold(
      backgroundColor: const Color(0xFF1A2238),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A2238),
        foregroundColor: Colors.white,
        title: const Text('Porto Seguro'),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                const Icon(
                  Icons.sailing,
                  size: 40,
                  color: Color(0xFFFFF59D),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      nomeExibido,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      'Navegador Anónimo',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      backgroundColor: abaSelecionada == 0
                          ? Colors.amber.shade200
                          : const Color(0xFF283350),
                      foregroundColor:
                      abaSelecionada == 0 ? Colors.black : Colors.white,
                    ),
                    onPressed: () {
                      setState(() => abaSelecionada = 0);
                    },
                    child: const Text(
                      'Guardados',
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      backgroundColor: abaSelecionada == 1
                          ? Colors.amber.shade200
                          : const Color(0xFF283350),
                      foregroundColor:
                      abaSelecionada == 1 ? Colors.black : Colors.white,
                    ),
                    onPressed: () {
                      setState(() => abaSelecionada = 1);
                    },
                    child: const Text(
                      'Meus Barcos',
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      backgroundColor: abaSelecionada == 2
                          ? Colors.amber.shade200
                          : const Color(0xFF283350),
                      foregroundColor:
                      abaSelecionada == 2 ? Colors.black : Colors.white,
                    ),
                    onPressed: () {
                      setState(() => abaSelecionada = 2);
                    },
                    child: const Text(
                      'Arquivados',
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _carregando
                  ? const Center(
                child: CircularProgressIndicator(color: Colors.white),
              )
                  : listaApresentada.isEmpty
                  ? const Center(
                child: Text(
                  'Ainda não existem barcos nesta secção.',
                  style: TextStyle(color: Colors.white70),
                ),
              )
                  : GridView.builder(
                itemCount: listaApresentada.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  final barco = listaApresentada[index];
                  return BoatCard(
                    boat: barco,
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BoatDetailScreen(
                            boat: barco,
                            estaArquivado: abaSelecionada == 2,
                          ),
                        ),
                      );
                      _carregarPortoSeguro();
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
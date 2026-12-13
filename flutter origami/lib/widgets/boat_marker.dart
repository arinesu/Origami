import 'package:flutter/material.dart';
import '../models/boat.dart';
import '../screens/boat_detail_screen.dart';

class BoatMarker extends StatelessWidget {
  final Boat boat;
  final VoidCallback onAtualizar;

  const BoatMarker({
    super.key,
    required this.boat,
    required this.onAtualizar,
  });

  static const Color _cartaoPapel = Color(0xFFE7D8C5);
  static const Color _azulMarinho = Color(0xFF00064C);
  static const Color _fundoBotao = Color(0x5E00064C);
  static const Color _textoBotao = Color(0xD3FFF7EE);

  Widget _botaoPilula({
    required String texto,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 195,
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
          style: const TextStyle(
            fontFamily: 'Courier Prime',
            fontSize: 16,
            color: _textoBotao,
          ),
        ),
      ),
    );
  }

  Future<void> _aoClicarNoBarco(BuildContext context) async {
    final querAbrir = await showDialog<bool>(
      context: context,
      barrierColor: Colors.black54,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 36),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
            decoration: ShapeDecoration(
              color: _cartaoPapel,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(36),
              ),
              shadows: const [
                BoxShadow(
                  color: Color(0x66000000),
                  blurRadius: 24,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: boat.cor,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.sailing,
                    color: _azulMarinho,
                    size: 24,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'Este barco traz uma mensagem de ${boat.emocao}, queres lê-la?',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'Courier Prime',
                    fontSize: 17,
                    height: 1.4,
                    color: _azulMarinho,
                  ),
                ),
                const SizedBox(height: 24),
                _botaoPilula(
                  texto: 'Abrir Barco',
                  onTap: () => Navigator.pop(dialogContext, true),
                ),
                const SizedBox(height: 12),
                _botaoPilula(
                  texto: 'Deixar seguir',
                  onTap: () => Navigator.pop(dialogContext, false),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (querAbrir == true && context.mounted) {
      final atualizou = await Navigator.push<bool>(
        context,
        MaterialPageRoute<bool>(
          builder: (context) => BoatDetailScreen(boat: boat),
        ),
      );

      if (atualizou == true) {
        onAtualizar();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _aoClicarNoBarco(context),
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: boat.cor,
          shape: BoxShape.circle,
          border: Border.all(
            color: boat.meuBarco ? Colors.amber.shade200 : Colors.white,
            width: boat.meuBarco ? 2 : 1.5,
          ),
          boxShadow: const [
            BoxShadow(
              color: Colors.black38,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: const Icon(
          Icons.sailing,
          size: 16,
          color: Color(0xFF1A2238),
        ),
      ),
    );
  }
}
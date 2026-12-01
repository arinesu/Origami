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

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: boat.cor,
        foregroundColor: Colors.black87,
        minimumSize: Size.zero, // Remove o tamanho mínimo padrão do botão
        tapTargetSize: MaterialTapTargetSize.shrinkWrap, // Remove a margem extra de toque
        padding: const EdgeInsets.all(5), // Controla a borda à volta do ícone
        // shape: const CircleBorder(), // Descomenta se quiseres o marcador redondo
      ),
      onPressed: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BoatDetailScreen(boat: boat),
          ),
        );
        onAtualizar();
      },
      child: const Icon(Icons.sailing, size: 16),
    );
  }
}
import 'package:flutter/material.dart';
import '../models/boat.dart';
import '../services/api_service.dart';

class BoatDetailScreen extends StatefulWidget {
  final Boat boat;
  final bool estaArquivado;

  const BoatDetailScreen({
    super.key,
    required this.boat,
    this.estaArquivado = false,
  });

  @override
  State<BoatDetailScreen> createState() => _BoatDetailScreenState();
}

class _BoatDetailScreenState extends State<BoatDetailScreen> {
  bool _processando = false;

  Future<void> _guardarBarco() async {
    setState(() => _processando = true);

    try {
      await ApiService.guardarBarco(widget.boat.id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Barco guardado no Porto Seguro!')),
      );
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _processando = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceFirst('Exception: ', '')),
          backgroundColor: Colors.red.shade700,
        ),
      );
    }
  }

  Future<void> _alternarArquivo() async {
    setState(() => _processando = true);
    final bool jaArquivado = widget.estaArquivado || widget.boat.arquivado;

    try {
      if (jaArquivado) {
        // Desarquivar: volta a marcar arquivado = FALSE no Porto Seguro
        await ApiService.guardarBarco(widget.boat.id);
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Barco removido dos Arquivados.')),
        );
      } else {
        // Arquivar: marca arquivado = TRUE no Porto Seguro
        await ApiService.arquivarBarco(widget.boat.id);
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Barco movido para os Arquivados.')),
        );
      }
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _processando = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceFirst('Exception: ', '')),
          backgroundColor: Colors.red.shade700,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool jaArquivado = widget.estaArquivado || widget.boat.arquivado;

    return Scaffold(
      backgroundColor: const Color(0xFFFBF8F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFBF8F2),
        title: Text('Barco: ${widget.boat.emocao}'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: widget.boat.cor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.sailing),
                    const SizedBox(width: 8),
                    Text(
                      'Emoção: ${widget.boat.emocao} • ${widget.boat.data}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              if (widget.boat.nicknameAutor != null) ...[
                const SizedBox(height: 12),
                Text(
                  'Enviado por ${widget.boat.nicknameAutor}',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
              const SizedBox(height: 24),
              Text(
                widget.boat.texto,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  color: Color(0xFF1A2238),
                ),
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: _processando ? null : _guardarBarco,
                    icon: const Icon(Icons.favorite_border),
                    label: const Text('Guardar'),
                  ),
                  const SizedBox(width: 12),
                  TextButton.icon(
                    onPressed: _processando ? null : _alternarArquivo,
                    icon: Icon(
                      jaArquivado
                          ? Icons.unarchive_outlined
                          : Icons.archive_outlined,
                    ),
                    label: Text(jaArquivado ? 'Desarquivar' : 'Arquivar'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: _processando ? null : () => Navigator.pop(context),
                child: const Text('Devolver ao Mar (Voltar)'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
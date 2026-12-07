import 'package:flutter/material.dart';

class Boat {
  final String id;
  final String texto;
  final String emocao;
  final String data;
  final Color cor;
  final double top;
  final double left;
  final bool meuBarco;
  final int? autorId;
  final String? nicknameAutor;
  final bool arquivado;

  const Boat({
    required this.id,
    required this.texto,
    required this.emocao,
    required this.data,
    required this.cor,
    required this.top,
    required this.left,
    required this.meuBarco,
    this.autorId,
    this.nicknameAutor,
    this.arquivado = false,
  });

  factory Boat.fromJson(Map<String, dynamic> json, {int? utilizadorAtualId}) {
    final int? autor = json['autor_id'] != null
        ? int.tryParse(json['autor_id'].toString())
        : null;

    return Boat(
      id: (json['id_barco'] ?? json['id'] ?? '').toString(),
      texto: json['texto']?.toString() ?? '',
      emocao: (json['tag_emocao'] ?? json['emocao'] ?? 'Calma').toString(),
      data: _formatarData(json['data_lancamento'] ?? json['data']),
      cor: _parseCor(json['cor']?.toString()),
      top: double.tryParse(
        (json['posicao_top'] ?? json['top'] ?? 0).toString(),
      ) ??
          0.0,
      left: double.tryParse(
        (json['posicao_left'] ?? json['left'] ?? 0).toString(),
      ) ??
          0.0,
      meuBarco: (autor != null && utilizadorAtualId != null)
          ? autor == utilizadorAtualId
          : (json['meuBarco'] == true),
      autorId: autor,
      nicknameAutor: json['nickname']?.toString(),
      arquivado: json['arquivado'] == 1 || json['arquivado'] == true,
    );
  }

  Map<String, dynamic> toJson({required int autorId}) {
    return {
      'autor_id': autorId,
      'texto': texto,
      'tag_emocao': emocao,
      'cor': corParaHex(cor),
      'posicao_top': top,
      'posicao_left': left,
    };
  }

  static String corParaHex(Color cor) {
    final hex = cor.toARGB32().toRadixString(16).padLeft(8, '0');
    return '#${hex.substring(2).toUpperCase()}';
  }

  static Color _parseCor(String? valor) {
    if (valor == null || valor.isEmpty) return const Color(0xFF93BCC4);

    final limpo = valor.trim().toLowerCase();

    // Suporta os nomes de cores do populate.sql
    switch (limpo) {
      case 'amarelo':
        return const Color(0xFFE5D27B);
      case 'azul':
        return const Color(0xFF93BCC4);
      case 'branco':
        return const Color(0xFFFBF8F2);
      case 'vermelho':
        return const Color(0xFFC86D68);
      case 'verde':
        return const Color(0xFFA8BD88);
      case 'roxo':
        return const Color(0xFF8E7A93);
    }

    // Suporta formatos hexadecimais (#RRGGBB ou 0xFFRRGGBB)
    final hex = limpo.replaceAll('#', '').replaceAll('0x', '');
    if (hex.length == 6) {
      final parsed = int.tryParse('FF$hex', radix: 16);
      if (parsed != null) return Color(parsed);
    } else if (hex.length == 8) {
      final parsed = int.tryParse(hex, radix: 16);
      if (parsed != null) return Color(parsed);
    }

    return const Color(0xFF93BCC4);
  }

  static String _formatarData(dynamic rawData) {
    if (rawData == null) return 'Agora mesmo';
    final texto = rawData.toString();
    final parsed = DateTime.tryParse(texto);
    if (parsed == null) return texto;

    final dia = parsed.day.toString().padLeft(2, '0');
    final mes = parsed.month.toString().padLeft(2, '0');
    final hora = parsed.hour.toString().padLeft(2, '0');
    final min = parsed.minute.toString().padLeft(2, '0');
    return '$dia/$mes • $hora:$min';
  }
}
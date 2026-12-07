import 'boat.dart';

class PortoSeguroItem {
  final int utilizadorId;
  final int barcoId;
  final String? dataRecolha;
  final bool arquivado;

  const PortoSeguroItem({
    required this.utilizadorId,
    required this.barcoId,
    this.dataRecolha,
    this.arquivado = false,
  });

  factory PortoSeguroItem.fromJson(Map<String, dynamic> json) {
    return PortoSeguroItem(
      utilizadorId: int.parse(json['utilizador_id'].toString()),
      barcoId: int.parse(json['barco_id'].toString()),
      dataRecolha: json['data_recolha']?.toString(),
      arquivado: json['arquivado'] == 1 || json['arquivado'] == true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'utilizador_id': utilizadorId,
      'barco_id': barcoId,
      'arquivado': arquivado,
    };
  }
}

class PortoSeguroData {
  final List<Boat> guardados;
  final List<Boat> meusBarcos;
  final List<Boat> arquivados;

  const PortoSeguroData({
    required this.guardados,
    required this.meusBarcos,
    required this.arquivados,
  });

  factory PortoSeguroData.fromJson(
      Map<String, dynamic> json, {
        required int utilizadorAtualId,
      }) {
    List<Boat> parseLista(dynamic lista) {
      if (lista is! List) return [];
      return lista
          .map((item) => Boat.fromJson(
        item as Map<String, dynamic>,
        utilizadorAtualId: utilizadorAtualId,
      ))
          .toList();
    }

    return PortoSeguroData(
      guardados: parseLista(json['guardados']),
      meusBarcos: parseLista(json['meus_barcos']),
      arquivados: parseLista(json['arquivados']),
    );
  }
}
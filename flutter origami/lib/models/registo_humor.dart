class RegistoHumor {
  final int? idRegisto;
  final String estadoEspirito;
  final String dataRegisto;
  final int utilizadorId;

  const RegistoHumor({
    this.idRegisto,
    required this.estadoEspirito,
    required this.dataRegisto,
    required this.utilizadorId,
  });

  factory RegistoHumor.fromJson(Map<String, dynamic> json) {
    return RegistoHumor(
      idRegisto: json['id_registo'] != null
          ? int.tryParse(json['id_registo'].toString())
          : null,
      estadoEspirito: json['estado_espirito']?.toString() ?? 'Calmo',
      dataRegisto: json['data_registo']?.toString() ?? '',
      utilizadorId: int.parse(json['utilizador_id'].toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'estado_espirito': estadoEspirito,
      'data_registo': dataRegisto,
      'utilizador_id': utilizadorId,
    };
  }
}
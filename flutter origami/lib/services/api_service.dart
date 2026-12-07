import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/boat.dart';
import '../models/porto_seguro.dart';
import '../models/user.dart';

class ApiService {
  // No Emulador Android, 10.0.2.2 aponta para o localhost do teu PC.
  // Se testares no Chrome/Windows Desktop, muda para 'http://localhost:3000/api'.
  static const String baseUrl = 'http://10.0.2.2:3000/api';

  // Guarda o utilizador logado em memória durante a sessão
  static User? utilizadorAtual;

  static const Map<String, String> _headers = {
    'Content-Type': 'application/json',
  };

  // 1. Registar Utilizador
  static Future<User> registar({
    required String email,
    required String password,
    required String nickname,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/registo'),
      headers: _headers,
      body: jsonEncode({
        'email': email,
        'password': password,
        'nickname': nickname,
      }),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode == 201) {
      final user = User(
        idUtilizador: int.parse(data['id_utilizador'].toString()),
        email: email,
        nickname: nickname,
      );
      utilizadorAtual = user;
      return user;
    } else {
      throw Exception(data['erro'] ?? 'Erro ao registar utilizador.');
    }
  }

  // 2. Login
  static Future<User> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: _headers,
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode == 200) {
      final user = User.fromJson(data['utilizador']);
      utilizadorAtual = user;
      return user;
    } else {
      throw Exception(data['erro'] ?? 'Email ou password incorretos.');
    }
  }

  // 3. Obter todos os barcos do Oceano Global
  static Future<List<Boat>> obterBarcos() async {
    final response = await http.get(Uri.parse('$baseUrl/barcos'));

    if (response.statusCode == 200) {
      final List<dynamic> lista = jsonDecode(response.body);
      return lista
          .map((json) => Boat.fromJson(
        json as Map<String, dynamic>,
        utilizadorAtualId: utilizadorAtual?.idUtilizador,
      ))
          .toList();
    } else {
      throw Exception('Erro ao carregar barcos do oceano.');
    }
  }

  // 4. Criar / Lançar um novo barco
  static Future<Boat> criarBarco({
    required String texto,
    required String emocao,
    required dynamic cor,
    required double top,
    required double left,
  }) async {
    final autorId = utilizadorAtual?.idUtilizador ?? 1;
    final corHex = cor is String ? cor : Boat.corParaHex(cor);

    final response = await http.post(
      Uri.parse('$baseUrl/barcos'),
      headers: _headers,
      body: jsonEncode({
        'autor_id': autorId,
        'texto': texto,
        'tag_emocao': emocao,
        'cor': corHex,
        'posicao_top': top,
        'posicao_left': left,
      }),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode == 201) {
      return Boat(
        id: data['id_barco'].toString(),
        texto: texto,
        emocao: emocao,
        data: 'Agora mesmo',
        cor: Boat.fromJson({'cor': corHex}).cor,
        top: top,
        left: left,
        meuBarco: true,
        autorId: autorId,
        nicknameAutor: utilizadorAtual?.nickname,
      );
    } else {
      throw Exception(data['erro'] ?? 'Erro ao lançar barco.');
    }
  }

  // 5. Guardar barco no Porto Seguro
  static Future<void> guardarBarco(String barcoId) async {
    final utilizadorId = utilizadorAtual?.idUtilizador ?? 1;
    final response = await http.post(
      Uri.parse('$baseUrl/barcos/guardar'),
      headers: _headers,
      body: jsonEncode({
        'utilizador_id': utilizadorId,
        'barco_id': int.parse(barcoId),
      }),
    );

    if (response.statusCode != 200) {
      final data = jsonDecode(response.body);
      throw Exception(data['erro'] ?? 'Erro ao guardar barco.');
    }
  }

  // 6. Arquivar barco
  static Future<void> arquivarBarco(String barcoId) async {
    final utilizadorId = utilizadorAtual?.idUtilizador ?? 1;
    final response = await http.put(
      Uri.parse('$baseUrl/barcos/arquivar'),
      headers: _headers,
      body: jsonEncode({
        'utilizador_id': utilizadorId,
        'barco_id': int.parse(barcoId),
      }),
    );

    if (response.statusCode != 200) {
      final data = jsonDecode(response.body);
      throw Exception(data['erro'] ?? 'Erro ao arquivar barco.');
    }
  }

  // 7. Obter Guardados, Meus Barcos e Arquivados do Porto Seguro
  static Future<PortoSeguroData> obterPortoSeguro() async {
    final utilizadorId = utilizadorAtual?.idUtilizador ?? 1;
    final response = await http.get(
      Uri.parse('$baseUrl/porto-seguro/$utilizadorId'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      return PortoSeguroData.fromJson(
        data,
        utilizadorAtualId: utilizadorId,
      );
    } else {
      throw Exception('Erro ao carregar o Porto Seguro.');
    }
  }
}
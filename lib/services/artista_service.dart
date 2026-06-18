import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/artista.dart';
import 'xano_service.dart';

class ArtistaService {

  Future<List<Artista>> buscarArtistas() async {

    final response = await http.get(
      Uri.parse("${XanoConfig.baseUrl}/artistas"),
    );

    if (response.statusCode == 200) {

      final List dados = jsonDecode(response.body);

      return dados
          .map((e) => Artista.fromJson(e))
          .toList();
    }

    throw Exception("Erro ao buscar artistas");
  }

  Future<void> cadastrarMusica({
    required String artista,
    required String musica,
    required String genero,
  }) async {

    final artistaResponse = await http.post(
      Uri.parse("${XanoConfig.baseUrl}/artistas"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "nome_artista": artista,
        "genero": genero,
      }),
    );

    final artistaJson =
        jsonDecode(artistaResponse.body);

    final artistaId = artistaJson["id"];

    await http.post(
      Uri.parse("${XanoConfig.baseUrl}/musicas_sucesso"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "artista_id": artistaId,
        "nome_musica": musica,
      }),
    );
  }
}
class Musica {
  final int? id;
  final int artistaId;
  final String nomeMusica;

  Musica({
    this.id,
    required this.artistaId,
    required this.nomeMusica,
  });

  factory Musica.fromJson(Map<String, dynamic> json) {
    return Musica(
      id: json['id'],
      artistaId: json['artista_id'],
      nomeMusica: json['nome_musica'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "artista_id": artistaId,
      "nome_musica": nomeMusica,
    };
  }
}
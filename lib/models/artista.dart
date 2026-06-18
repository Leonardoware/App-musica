class Artista {
  final int? id;
  final String nomeArtista;
  final String genero;

  Artista({
    this.id,
    required this.nomeArtista,
    required this.genero,
  });

  factory Artista.fromJson(Map<String, dynamic> json) {
    return Artista(
      id: json['id'],
      nomeArtista: json['nome_artista'],
      genero: json['genero'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "nome_artista": nomeArtista,
      "genero": genero,
    };
  }
}
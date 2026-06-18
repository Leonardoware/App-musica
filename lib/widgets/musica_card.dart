import 'package:flutter/material.dart';

class MusicaCard extends StatelessWidget {

  final String musica;
  final String artista;
  final String genero;

  const MusicaCard({
    super.key,
    required this.musica,
    required this.artista,
    required this.genero,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      child: ListTile(
        leading: const Icon(Icons.person),
        title: Text(musica),
        subtitle: Text(artista),
        trailing: Text(
          genero,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
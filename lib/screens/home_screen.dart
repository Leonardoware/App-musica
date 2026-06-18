import 'package:flutter/material.dart';

import '../services/artista_service.dart';
import 'cadastro_musica_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final service = ArtistaService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 30,
                  ),

                  const Spacer(),

                  const Text(
                    "Fipotys♫",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),

            const Text(
              "Artistas",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: FutureBuilder(
                future: service.buscarArtistas(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  final artistas = snapshot.data!;

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                    ),
                    itemCount: artistas.length,
                    itemBuilder: (_, index) {
                      final artista = artistas[index];

                      return Padding(
                        padding:
                            const EdgeInsets.only(bottom: 14),
                        child: Container(
                          height: 56,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius:
                                BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              const SizedBox(width: 8),

                              CircleAvatar(
                                radius: 18,
                                backgroundColor:
                                    Colors.blueGrey,
                                child: Text(
                                  artista.nomeArtista[0]
                                      .toUpperCase(),
                                ),
                              ),

                              const SizedBox(width: 18),

                              Expanded(
                                child: Text(
                                  artista.nomeArtista,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(
                bottom: 30,
              ),
              child: FloatingActionButton(
                backgroundColor: Colors.cyan,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const CadastroMusicaScreen(),
                    ),
                  );
                },
                child: const Icon(
                  Icons.add,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
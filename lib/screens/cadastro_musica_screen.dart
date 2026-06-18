import 'package:flutter/material.dart';

import '../services/artista_service.dart';

class CadastroMusicaScreen extends StatefulWidget {
  const CadastroMusicaScreen({super.key});

  @override
  State<CadastroMusicaScreen> createState() =>
      _CadastroMusicaScreenState();
}

class _CadastroMusicaScreenState
    extends State<CadastroMusicaScreen> {
  final artistaController =
      TextEditingController();

  final musicaController =
      TextEditingController();

  final generoController =
      TextEditingController();

  final service = ArtistaService();

  bool loading = false;

  Future<void> salvar() async {
    setState(() {
      loading = true;
    });

    await service.cadastrarMusica(
      artista: artistaController.text,
      musica: musicaController.text,
      genero: generoController.text,
    );

    setState(() {
      loading = false;
    });

    Navigator.pop(context);
  }

  InputDecoration campo(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: Colors.white70,
        fontSize: 12,
      ),
      filled: true,
      fillColor: Colors.grey.shade700,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide.none,
      ),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 10),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),

                  const Spacer(),

                  const Text(
                    "Fipotys♫",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                    ),
                  ),
                ],
              ),
            ),

            const Text(
              "Cadastrar música",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Preencher cadastro",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: 180,
              child: TextField(
                controller: artistaController,
                style:
                    const TextStyle(color: Colors.white),
                decoration:
                    campo("Cantor(s) ou banda"),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: 180,
              child: TextField(
                controller: musicaController,
                style:
                    const TextStyle(color: Colors.white),
                decoration:
                    campo("Nome da música"),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: 180,
              child: TextField(
                controller: generoController,
                style:
                    const TextStyle(color: Colors.white),
                decoration:
                    campo("Gênero musical"),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: 130,
              height: 42,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyan,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(0),
                  ),
                ),
                onPressed: loading ? null : salvar,
                child: loading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child:
                            CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    : const Text(
                        "Salvar",
                        style: TextStyle(
                          fontSize: 18,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
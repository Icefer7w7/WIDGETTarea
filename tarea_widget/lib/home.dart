import 'package:flutter/material.dart';
import 'widgets/custom_button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 37, 19, 63),
      body: Center(
        child: SingleChildScrollView( 
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "POKEMON ZA",
                style: TextStyle(
                  color: Color.fromARGB(255, 215, 215, 215),
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Orbitron',
                ),
              ),
              const SizedBox(height: 16),

              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600), 
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20), 
                  child: Text(
                    "No importa si es tu primera vez lanzando una Pokébola o si eres un gran fan de la saga, Leyendas Pokémon: Z-A tiene algo para todos los tipos de Entrenadores. Disfruta de una experiencia de juego clásica con varias novedades que van a revolucionar tu aventura RPG de Pokémon.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color.fromARGB(179, 255, 255, 255),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              Image.asset(
                "assets/pokemon.png", 
                height: 200,
              ),
              const SizedBox(height: 24),
              const Text(
                "DESCARGA AHORA",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color.fromARGB(179, 255, 255, 255),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 40),

              //////// Botón personalizado////////
              CustomButton(
                text: "⬇ Descargar",
                color: Colors.red,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("DESCARGA INICIADA (virus) - - - - - - - -")),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

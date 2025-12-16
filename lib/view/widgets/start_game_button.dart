import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:movilw/viewmodel/providers/game_provider.dart';
import 'package:movilw/viewmodel/providers/word_provider.dart';

class StartGameButton extends StatelessWidget {
  final TextEditingController controller;

  const StartGameButton({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final gameProvider = context.watch<GameProvider>();
    final wordProvider = context.read<WordProvider>();

    return ElevatedButton.icon(
      icon: Icon(
     
        gameProvider.isPlaying ? Icons.refresh : Icons.play_arrow,
        size: 28, 
      ),
      label: Text(gameProvider.isPlaying ? "Reiniciar" : "Iniciar Juego"), 
      onPressed: () {
        if (!gameProvider.isPlaying) {
   
          gameProvider.startGame();
          wordProvider.newWord();
          controller.clear();
        } else {
          
          gameProvider.endGame();
          gameProvider.startGame();
          wordProvider.newWord();
          controller.clear();
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue.shade900,
        foregroundColor: Colors.white,
   
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
        textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold), 
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
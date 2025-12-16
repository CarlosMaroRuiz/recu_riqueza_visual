import 'package:flutter/material.dart';
import 'package:movilw/view/widgets/translation_input.dart';
import 'package:movilw/view/widgets/word_card.dart';
import 'package:provider/provider.dart';

import 'package:movilw/view/widgets/circular_timer_widget.dart';
import 'package:movilw/view/widgets/start_score.dart';
import 'package:movilw/view/widgets/start_game_button.dart';
import 'package:movilw/viewmodel/providers/game_provider.dart';
import 'package:movilw/viewmodel/providers/word_provider.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gameProvider = context.watch<GameProvider>();
    final wordProvider = context.watch<WordProvider>();

    // Sincronizar el controller con el provider
    if (_controller.text != wordProvider.textInput) {
      _controller.value = TextEditingValue(
        text: wordProvider.textInput,
        selection: TextSelection.collapsed(offset: wordProvider.textInput.length),
      );
    }

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text('Juego de Traducción'),
        leading: Center(
          child: Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: CircularTimerWidget(),
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: StarScoreWidget(),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            reverse: true,
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Ajusta la columna al contenido
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 50),

                // Mostrar palabra solo si el juego está activo
                if (gameProvider.isPlaying)
                  const Column(
                    children: [
                      SizedBox(height: 10),
                      WordDisplayCard(),
                    ],
                  ),

                const SizedBox(height: 40),

                // Mostrar input solo si el juego está activo
                if (gameProvider.isPlaying)
                  TranslationInputWidget(controller: _controller),

                const SizedBox(height: 40),

                // Mostrar botón solo si el juego NO está activo
                if (!gameProvider.isPlaying)
                  StartGameButton(controller: _controller),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

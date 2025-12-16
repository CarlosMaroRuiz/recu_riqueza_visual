import 'package:flutter/material.dart';
import 'package:movilw/viewmodel/providers/game_provider.dart';
import 'package:provider/provider.dart';


class StarScoreWidget extends StatelessWidget {
  const StarScoreWidget({super.key});

  @override
  Widget build(BuildContext context) {
    
    final gameProvider = context.watch<GameProvider>();

    return FittedBox(
      fit: BoxFit.scaleDown, 
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.star,
            color: Color(0xFFFFC700),
            size: 50, // Tamaño grande de la estrella
          ),
          const SizedBox(height: 4),
          Text(
            '${gameProvider.score}',
            style: const TextStyle(
              fontSize: 24, 
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

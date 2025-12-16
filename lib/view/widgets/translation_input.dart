import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Para HapticFeedback
import 'package:movilw/viewmodel/providers/game_provider.dart';
import 'package:movilw/viewmodel/providers/word_provider.dart';
import 'dart:math' as math;
import 'package:provider/provider.dart';

class TranslationInputWidget extends StatefulWidget {
  final TextEditingController controller;

  const TranslationInputWidget({
    super.key,
    required this.controller,
  });

  @override
  State<TranslationInputWidget> createState() => _TranslationInputWidgetState();
}

class _TranslationInputWidgetState extends State<TranslationInputWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();
    
    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    
    _shakeAnimation = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _shakeController, curve: Curves.elasticIn),
    );
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  void _triggerShake() {
    _shakeController.reset();
    _shakeController.forward().then((_) {
      _shakeController.reverse();
    });
  }

  @override
  Widget build(BuildContext context) {
    final gameProvider = context.read<GameProvider>();
    final wordProvider = context.read<WordProvider>();

    return AnimatedBuilder(
      animation: _shakeAnimation,
      builder: (context, child) {
        final shakeOffset = math.sin(_shakeAnimation.value * math.pi * 8) * 3.0;
            
        return Transform.translate(
          offset: Offset(shakeOffset, 0),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFF7A6B8A),
              borderRadius: BorderRadius.circular(25.0),
              border: Border.all(color: Colors.white, width: 1.5),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 4.0),
            child: TextField(
              controller: widget.controller,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w400, color: Colors.white),
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: "Escribe la traducción",
                hintStyle: TextStyle(
                  color: Color(0xFFD4C4E0),
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
                contentPadding: EdgeInsets.symmetric(vertical: 16.0),
              ),
              onChanged: (value) {
                // Vibrar levemente al escribir
                HapticFeedback.lightImpact();

                // Activar temblor
                _triggerShake();
                
         
                wordProvider.setTextInput(value, gameProvider);

                if (wordProvider.textInput.isEmpty) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    widget.controller.clear();
                  });
                }
              },
            ),
          ),
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:movilw/viewmodel/providers/word_provider.dart';
import 'dart:math' as math;


class WordDisplayCard extends StatefulWidget {
  const WordDisplayCard({
    super.key,
  });

  @override
  State<WordDisplayCard> createState() => _WordDisplayCardState();
}

class _WordDisplayCardState extends State<WordDisplayCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _flipController;
  late Animation<double> _flipAnimation;
  
  String? _previousWord;
  final bool _isCorrect = false;

  @override
  void initState() {
    super.initState();
    
    // Configurar el controlador de animación para el giro
    _flipController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    
    // Crear la animación de giro (de 0 a 1 = 360 grados)
    _flipAnimation = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _flipController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _flipController.dispose();
    super.dispose();
  }

  void _triggerFlip() {
    _flipController.reset();
    _flipController.forward();
  }

  @override
  Widget build(BuildContext context) {
  
    final wordProvider = context.watch<WordProvider>();
    

    final currentWord = wordProvider.currentWord?.english;
    if (_previousWord != null && _previousWord != currentWord && currentWord != null) {
     
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _triggerFlip();
      });
    }
    _previousWord = currentWord;
    
   
    final String displayWord = wordProvider.currentWord?.english ?? 'INICIA EL JUEGO';

    return AnimatedBuilder(
      animation: _flipAnimation,
      builder: (context, child) {
    
        final rotationAngle = _flipAnimation.value * 2 * math.pi;
        
        return Center(
          child: Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001) 
              ..rotateY(rotationAngle), 
            child: Container(
            
              padding: const EdgeInsets.symmetric(vertical: 30.0, horizontal: 40.0),
            
              margin: const EdgeInsets.only(top: 20.0, bottom: 20.0),
              decoration: BoxDecoration(
         
                color: wordProvider.currentWord != null ? const Color(0xFF3B1E72) : Colors.grey.shade600, 
    
                borderRadius: BorderRadius.circular(20.0),
              
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF3B1E72).withOpacity(0.1),
                    spreadRadius: 2,
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  displayWord.toUpperCase(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 48, 
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: 2.0,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
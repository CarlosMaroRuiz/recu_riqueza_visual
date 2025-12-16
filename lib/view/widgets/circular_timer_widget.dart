import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:movilw/viewmodel/providers/game_provider.dart'; 

class CircularTimerWidget extends StatelessWidget {


  const CircularTimerWidget({super.key});


  static const int _totalGameDuration = 30; 

  @override
  Widget build(BuildContext context) {

    final gameProvider = context.watch<GameProvider>();
    final int timeLeft = gameProvider.timeLeft;
    
 
    // progress será 1.0 si timeLeft es 30, y ~0.0 si timeLeft es 0.
    final double progress = timeLeft / _totalGameDuration;
    
    
    // se limita el progreso a 1.0 para que el círculo no se dibuje de forma incorrecta.
    final double clampedProgress = progress.clamp(0.0, 1.0); 
    
   
    const double size = 40.0; 
    const double stroke = 4.0;
    
   
    final Color progressColor = timeLeft > 10 ? 
        const Color(0xFF1976D2) : 
        Colors.red.shade600;     

    final Color textColor = progressColor;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
       
          CircularProgressIndicator(
          
            value: clampedProgress, 
            
            strokeWidth: stroke, 
            
           
            backgroundColor: const Color(0xFF3B1E72).withOpacity(0.2), 
            
          
            valueColor: AlwaysStoppedAnimation<Color>(progressColor),
          ),
          
      
          Text(
            timeLeft.toString(),
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: textColor, 
            ),
          ),
        ],
      ),
    );
  }
}
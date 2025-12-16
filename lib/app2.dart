import 'package:flutter/material.dart';
import 'package:movilw/viewmodel/providers/game_provider.dart';
import 'package:movilw/viewmodel/providers/word_provider.dart';
import 'package:provider/provider.dart'; 
import 'package:movilw/view/pages/game_page.dart';

const Color _darkPurpleBackground = Color(0xFF171520);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider( 
      providers: [
        ChangeNotifierProvider(create: (context) => GameProvider()),
        ChangeNotifierProvider(create: (context) => WordProvider()),
      ],
      child: MaterialApp(
        title: 'Verbo Challenge',
        
        theme: ThemeData(
       
          brightness: Brightness.dark, 
        
          scaffoldBackgroundColor: _darkPurpleBackground, 
          
       
          appBarTheme: const AppBarTheme(
            backgroundColor: _darkPurpleBackground,
            elevation: 0, 
            centerTitle: true,
          ),
          
         
          textTheme: const TextTheme(
            bodyLarge: TextStyle(color: Colors.white),
            bodyMedium: TextStyle(color: Colors.white70),
          ),
        ),
        
        home: const GamePage()
      ),
    );
  }
}
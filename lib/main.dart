import 'package:flutter/material.dart'; import 'screens/lobby_screen.dart';
void main(){ WidgetsFlutterBinding.ensureInitialized(); runApp(const UnoApp()); }
class UnoApp extends StatelessWidget{ const UnoApp({super.key}); @override Widget build(BuildContext c){ return MaterialApp(debugShowCheckedModeBanner:false, title:'UNO', theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.red), useMaterial3: true), home: const LobbyScreen()); } }

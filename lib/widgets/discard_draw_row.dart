import 'package:flutter/material.dart'; import '../game/uno_card.dart'; import 'card_view.dart';
class DiscardDrawRow extends StatelessWidget{ final UnoCard top; final VoidCallback onDraw; const DiscardDrawRow({super.key, required this.top, required this.onDraw});
  @override Widget build(BuildContext c){ return Row(mainAxisAlignment: MainAxisAlignment.center, children:[
    Column(children:[const Text('Discard', style: TextStyle(color: Colors.white)), CardView(card: top)]), const SizedBox(width:24),
    Column(children:[const Text('Draw', style: TextStyle(color: Colors.white)), GestureDetector(onTap:onDraw, child: Container(width:70,height:110,alignment:Alignment.center,
      decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.white,width:3)),
      child: Image.asset('assets/cards/back.png', fit: BoxFit.cover)))]) ]); } }

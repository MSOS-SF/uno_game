import 'package:flutter/material.dart'; import '../game/uno_card.dart'; import 'card_view.dart';
class HandView extends StatelessWidget{ final List<UnoCard> hand; final void Function(UnoCard) onPlay; const HandView({super.key, required this.hand, required this.onPlay});
  @override Widget build(BuildContext c){ return SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children:[for(final x in hand) CardView(card:x, onTap:()=>onPlay(x))])); } }

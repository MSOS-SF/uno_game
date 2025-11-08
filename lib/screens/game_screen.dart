import 'package:flutter/material.dart';
import '../game/game_state.dart'; import '../game/ai_player.dart'; import '../game/uno_card.dart';
import '../widgets/hand_view.dart'; import '../widgets/discard_draw_row.dart'; import '../widgets/opponent_pile.dart';
import '../net/net_service.dart';
class GameScreen extends StatefulWidget{ final String playerName; final NetService? net; const GameScreen({super.key, required this.playerName, this.net}); @override State<GameScreen> createState()=>_GameScreenState(); }
class _GameScreenState extends State<GameScreen>{ late GameState gs; bool pressedUno=false; bool isHost=false;
  @override void initState(){ super.initState(); gs=GameState.newGame([widget.playerName,'Nelson','市野','Micaela']); isHost=widget.net?.role==NetRole.host; WidgetsBinding.instance.addPostFrameCallback((_)=>_maybeAIMove()); }
  void _maybeAIMove() async { if(gs.gameOver) return; final who=gs.players[gs.currentIndex].id; if(who!=widget.playerName && widget.net==null){ await Future.delayed(const Duration(milliseconds:400)); setState(()=>AIPlayer.takeTurn(gs)); _maybeAIMove(); } }
  @override Widget build(BuildContext c){ final me=gs.players.firstWhere((p)=>p.id==widget.playerName, orElse: ()=>gs.players[0]); final current=gs.players[gs.currentIndex].id;
    return Scaffold(backgroundColor: const Color(0xFF5E3BC7), body: SafeArea(child: Stack(children:[
      Align(alignment: Alignment.center, child: DiscardDrawRow(top: gs.top, onDraw: _onDraw)),
      if(gs.players.length>1) Align(alignment: Alignment.topCenter, child: Padding(padding: const EdgeInsets.only(top:8), child: OpponentPile(name: gs.players[1].id, count: gs.players[1].hand.length, orientation: Axis.horizontal))),
      if(gs.players.length>2) Align(alignment: Alignment.centerRight, child: Padding(padding: const EdgeInsets.only(right:8), child: OpponentPile(name: gs.players[2].id, count: gs.players[2].hand.length, orientation: Axis.vertical))),
      if(gs.players.length>3) Align(alignment: Alignment.centerLeft, child: Padding(padding: const EdgeInsets.only(left:8), child: OpponentPile(name: gs.players[3].id, count: gs.players[3].hand.length, orientation: Axis.vertical))),
      Positioned(left:12,right:12,top:6, child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children:[ Text('Turn: '+current+(gs.direction==1?'  ↻':'  ↺'), style: const TextStyle(color: Colors.white)), Text('Top: '+gs.top.rank.name+(gs.forcedColor!=null?' ('+gs.forcedColor!.name+')':''), style: const TextStyle(color: Colors.white70)), ])),
      Align(alignment: Alignment.bottomCenter, child: Container(padding: const EdgeInsets.only(bottom:8, top:4), child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children:[
        Padding(padding: const EdgeInsets.symmetric(horizontal:12), child: Text(widget.playerName, style: const TextStyle(color: Colors.white70))),
        HandView(hand: me.hand, onPlay: (card){ final legal=gs.legalMoves(me); if(!legal.contains(card)) return; if(card.isWild){ _chooseColor().then((c){ if(c!=null){ setState(()=>gs.playCard(gs.currentIndex, card, chooseColor: c)); _maybeAIMove(); }});} else { setState(()=>gs.playCard(gs.currentIndex, card)); _maybeAIMove(); } }),
        const SizedBox(height:8), ]))),
      Positioned(right:16,bottom:16, child: ElevatedButton(onPressed: (){ setState(()=>pressedUno=true); }, child: const Text('UNO'))),
    ]))); }
  Future<void> _onDraw() async { if(gs.gameOver) return; final me=gs.players[gs.currentIndex]; if(me.id!=widget.playerName) return;
    setState((){ if(gs.pendingDraw>0){ gs.handlePendingDrawIfAny(); } else { gs.drawCards(gs.currentIndex,1); final l=gs.legalMoves(me); if(l.isEmpty){ gs.advanceTurn(); } } }); _maybeAIMove(); }
  Future<UnoColor?> _chooseColor() async { return showDialog<UnoColor>(context: context, builder: (_)=>AlertDialog(title: const Text('Choose color'), content: Wrap(spacing:8, children:[
    ElevatedButton(onPressed: ()=>Navigator.pop(context, UnoColor.red), child: const SizedBox(width:24,height:24)),
    ElevatedButton(onPressed: ()=>Navigator.pop(context, UnoColor.yellow), child: const SizedBox(width:24,height:24)),
    ElevatedButton(onPressed: ()=>Navigator.pop(context, UnoColor.green), child: const SizedBox(width:24,height:24)),
    ElevatedButton(onPressed: ()=>Navigator.pop(context, UnoColor.blue), child: const SizedBox(width:24,height:24)),
  ]))); }
}

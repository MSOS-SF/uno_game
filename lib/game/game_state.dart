import 'uno_card.dart'; import 'uno_deck.dart'; import 'uno_rules.dart';
class PlayerState { final String id; final List<UnoCard> hand; PlayerState(this.id,this.hand); }
class GameState {
  final List<PlayerState> players; final UnoDeck drawPile; final List<UnoCard> discard;
  int currentIndex=0; int direction=1; UnoColor? forcedColor; int pendingDraw=0; bool gameOver=false;
  GameState(this.players,this.drawPile,this.discard);
  factory GameState.newGame(List<String> names){ final d=UnoDeck(); final ps=names.map((n)=>PlayerState(n,[])).toList();
    for(int i=0;i<7;i++){ for(final p in ps){ p.hand.add(d.draw()); } } final discard=<UnoCard>[]; discard.add(d.draw()); return GameState(ps,d,discard); }
  UnoCard get top=>discard.last;
  List<UnoCard> legalMoves(PlayerState p)=>p.hand.where((c)=>UnoRules.canPlay(c,top,forcedColor)).toList();
  void playCard(int idx, UnoCard card,{UnoColor? chooseColor}){ final p=players[idx]; if(!legalMoves(p).contains(card)) return;
    p.hand.remove(card); discard.add(card); forcedColor=card.isWild?(chooseColor??UnoColor.red):null;
    switch(card.rank){ case UnoRank.reverse: direction*=-1; break; case UnoRank.skip: advanceTurn(); break; case UnoRank.drawTwo: pendingDraw+=2; break; case UnoRank.wildDraw4: pendingDraw+=4; break; default: break; }
    if(p.hand.isEmpty){ gameOver=true; } else { advanceTurn(); } }
  void drawCards(int idx,int c){ for(int i=0;i<c;i++){ if(drawPile.isEmpty){ final t=discard.removeLast(); drawPile.putBottom(discard.toList()); discard..clear()..add(t);} players[idx].hand.add(drawPile.draw()); } }
  void handlePendingDrawIfAny(){ if(pendingDraw>0){ drawCards(currentIndex,pendingDraw); pendingDraw=0; advanceTurn(); } }
  void advanceTurn(){ currentIndex=(currentIndex+direction)%players.length; if(currentIndex<0) currentIndex+=players.length; } }

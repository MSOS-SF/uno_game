import 'uno_card.dart'; import 'game_state.dart';
class AIPlayer { static void takeTurn(GameState gs){ if(gs.gameOver) return; final me=gs.players[gs.currentIndex];
  if(gs.pendingDraw>0){ gs.handlePendingDrawIfAny(); return; } final legal=gs.legalMoves(me);
  if(legal.isEmpty){ gs.drawCards(gs.currentIndex,1); final a=gs.legalMoves(me); if(a.isEmpty){ gs.advanceTurn(); } else { gs.playCard(gs.currentIndex,a.first); } return; }
  gs.playCard(gs.currentIndex, legal.first); } }

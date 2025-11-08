import 'uno_card.dart';
class UnoRules { static bool canPlay(UnoCard card, UnoCard top, UnoColor? chosenWildColor){
    if(card.isWild) return true; if(top.isWild && chosenWildColor!=null) return card.color==chosenWildColor;
    return card.color==top.color || card.rank==top.rank; } }

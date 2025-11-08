import 'dart:math'; import 'uno_card.dart';
class UnoDeck { final List<UnoCard> _cards=[]; final _rng=Random();
  UnoDeck(){ for(final color in [UnoColor.red,UnoColor.yellow,UnoColor.green,UnoColor.blue]){
      _cards.add(UnoCard(color, UnoRank.zero));
      for(final rank in [UnoRank.one,UnoRank.two,UnoRank.three,UnoRank.four,UnoRank.five,UnoRank.six,UnoRank.seven,UnoRank.eight,UnoRank.nine,UnoRank.skip,UnoRank.reverse,UnoRank.drawTwo]){
        _cards..add(UnoCard(color,rank))..add(UnoCard(color,rank)); } }
    for(int i=0;i<4;i++){ _cards.add(const UnoCard(UnoColor.wild,UnoRank.wild)); _cards.add(const UnoCard(UnoColor.wild,UnoRank.wildDraw4)); } shuffle(); }
  void shuffle()=>_cards.shuffle(_rng); UnoCard draw()=>_cards.removeLast(); bool get isEmpty=>_cards.isEmpty;
  void putBottom(List<UnoCard> cards){ _cards.insertAll(0,cards); shuffle(); } }

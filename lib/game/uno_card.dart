enum UnoColor { red, yellow, green, blue, wild }
enum UnoRank { zero, one, two, three, four, five, six, seven, eight, nine, skip, reverse, drawTwo, wild, wildDraw4 }
class UnoCard { final UnoColor color; final UnoRank rank; const UnoCard(this.color, this.rank);
  bool get isWild => rank == UnoRank.wild || rank == UnoRank.wildDraw4; @override String toString()=>'$(color: $color, rank: $rank)'; }

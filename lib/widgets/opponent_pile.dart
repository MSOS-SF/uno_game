import 'package:flutter/material.dart';
class OpponentPile extends StatelessWidget{ final String name; final int count; final Axis orientation; const OpponentPile({super.key, required this.name, required this.count, required this.orientation});
  @override Widget build(BuildContext c){ const w=52.0,h=82.0; final n=count.clamp(0,7); final cards=List.generate(n,(i)=>Positioned(left:orientation==Axis.horizontal?10.0*i:0, top:orientation==Axis.vertical?10.0*i:0,
    child: Container(width:w,height:h,decoration:BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color:Colors.white,width:2)), clipBehavior: Clip.antiAlias,
      child: Image.asset('assets/cards/back.png', fit: BoxFit.cover))));
    return Column(mainAxisSize: MainAxisSize.min, children:[ SizedBox(width:orientation==Axis.horizontal?(w+10.0*(n-1)):w, height:orientation==Axis.vertical?(h+10.0*(n-1)):h, child: Stack(children: cards)), const SizedBox(height:6),
      Container(padding: const EdgeInsets.symmetric(horizontal:8,vertical:4), decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white24)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [Text(name, style: const TextStyle(color: Colors.white)), const SizedBox(width:8), CircleAvatar(radius:12, backgroundColor: Colors.orange, child: Text('$count', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))) ])) ]); } }

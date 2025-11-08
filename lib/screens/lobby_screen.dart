import 'package:flutter/material.dart'; import '../net/net_service.dart'; import 'game_screen.dart';
class LobbyScreen extends StatefulWidget{ const LobbyScreen({super.key}); @override State<LobbyScreen> createState()=>_LobbyScreenState(); }
class _LobbyScreenState extends State<LobbyScreen>{ final TextEditingController _name=TextEditingController(text:'Player'); bool _isHosting=false; NetService? _net; final List<String> _joined=[];
  @override void dispose(){ _net?.stop(); super.dispose(); }
  void _startHost() async { setState(()=>_isHosting=true);
    _net=NetService(endpointName:_name.text.trim().isEmpty?'Player':_name.text.trim(), role: NetRole.host,
      onConnect:(id){ setState(()=>_joined.add(id)); }, onDisconnect:(id){ setState(()=>_joined.remove(id)); }, onMessage:(id,msg){});
    await _net!.start(); }
  void _startClient() async { _net=NetService(endpointName:_name.text.trim().isEmpty?'Player':_name.text.trim(), role: NetRole.client, onMessage:(id,msg){}); await _net!.start(); }
  void _startGame(){ Navigator.of(context).push(MaterialPageRoute(builder: (_)=>GameScreen(playerName:_name.text.trim().isEmpty?'Player':_name.text.trim(), net:_net))); }
  @override Widget build(BuildContext c){ return Scaffold(backgroundColor: Colors.black, body: SafeArea(child: Stack(children:[
    Positioned(right:16, top:12, child: SizedBox(width:220, child: TextField(controller:_name, style: const TextStyle(color: Colors.white),
      decoration: const InputDecoration(labelText:'Your Name', labelStyle: TextStyle(color: Colors.white70), enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.white54)), focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.white)),),))),
    Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children:[ const Text('UNO', style: TextStyle(color: Colors.white, fontSize: 56, fontWeight: FontWeight.w900)),
      const SizedBox(height: 16), Wrap(spacing:12, children:[ ElevatedButton(onPressed:_startHost, child: const Text('Host Game')), ElevatedButton(onPressed:_startClient, child: const Text('Join Game')), ]),
      const SizedBox(height: 12), if(_isHosting) Text('Joined: ${_joined.length}', style: const TextStyle(color: Colors.white70)), const SizedBox(height: 24),
      ElevatedButton(onPressed:_startGame, child: const Text('Start Local/Online')), const SizedBox(height:8), const Text('v2.0 Nearby Multiplayer (Android)', style: TextStyle(color: Colors.white54)), ])) ]))); } }

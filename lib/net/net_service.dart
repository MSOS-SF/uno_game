import 'dart:convert'; import 'package:nearby_connections/nearby_connections.dart';
enum NetRole { host, client }
class NetService {
  final Strategy strategy = Strategy.P2P_CLUSTER;
  final String endpointName; final NetRole role;
  final void Function(String endpointId, Map<String,dynamic> msg)? onMessage;
  final void Function(String endpointId)? onConnect; final void Function(String endpointId)? onDisconnect;
  final Map<String, ConnectionInfo> peers = {};
  NetService({required this.endpointName, required this.role, this.onMessage, this.onConnect, this.onDisconnect});
  Future<void> start() async {
    if (role == NetRole.host) {
      await Nearby().startAdvertising(endpointName, strategy,
        onConnectionInitiated: (id, info) async {
          peers[id]=info;
          await Nearby().acceptConnection(id,
            onPayLoadRecieved: (eid, payload) { final b=payload.bytes; if(b!=null){ final msg=json.decode(utf8.decode(b)) as Map<String,dynamic>; onMessage?.call(eid,msg);} },
            onPayloadTransferUpdate: (id, upd) {});
        },
        onConnectionResult: (id, status) { onConnect?.call(id); },
        onDisconnected: (id) { onDisconnect?.call(id); peers.remove(id); },
        serviceId: "uno.multiplayer");
    } else {
      await Nearby().startDiscovery(endpointName, strategy,
        onEndpointFound: (id, name, serviceId) async {
          await Nearby().requestConnection(endpointName, id,
            onConnectionInitiated: (eid, info) async {
              peers[eid]=info;
              await Nearby().acceptConnection(eid,
                onPayLoadRecieved: (rid, payload) { final b=payload.bytes; if(b!=null){ final msg=json.decode(utf8.decode(b)) as Map<String,dynamic>; onMessage?.call(rid,msg);} },
                onPayloadTransferUpdate: (id, upd) {});
            },
            onConnectionResult: (id, status) { onConnect?.call(id); },
            onDisconnected: (id) { onDisconnect?.call(id); peers.remove(id); });
        },
        onEndpointLost: (id) {}, serviceId: "uno.multiplayer");
    } }
  Future<void> stop() async { await Nearby().stopAllEndpoints(); await Nearby().stopAdvertising(); await Nearby().stopDiscovery(); }
  Future<void> sendJson(String endpointId, Map<String,dynamic> data) async { await Nearby().sendBytesPayload(endpointId, utf8.encode(json.encode(data))); }
  Future<void> broadcastJson(Map<String,dynamic> data) async { for(final id in peers.keys){ await sendJson(id, data); } }
}

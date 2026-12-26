import 'dart:async';

import 'package:aurora/shared/services/mcp/json_rpc_peer.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
      'RPC reply and timeout do not wait for the HTTP response stream to close',
      () async {
    final messages = StreamController<Map<String, dynamic>>();
    final sending = Completer<void>();
    final peer = JsonRpcPeer(
        incoming: messages.stream,
        send: (message) {
          if (message['method'] == 'ok') {
            messages.add({'id': message['id'], 'result': 42});
          }
          if (message['method'] == 'send-error') {
            throw StateError('send failed');
          }
          return sending.future;
        });
    addTearDown(() async {
      sending.complete();
      await peer.close();
      await messages.close();
    });
    expect(await peer.request('ok').timeout(const Duration(seconds: 1)), 42);
    await expectLater(
        peer.request('stall', timeout: const Duration(milliseconds: 30)),
        throwsA(isA<TimeoutException>()));
    await expectLater(peer.request('send-error'), throwsStateError);
    expect(await peer.request('ok').timeout(const Duration(seconds: 1)), 42);
    final pending = expectLater(peer.request('stall'), throwsStateError);
    await messages.close();
    await pending;
  });
}

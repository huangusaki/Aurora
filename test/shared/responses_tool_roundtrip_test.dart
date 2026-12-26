import 'dart:convert';
import 'dart:io';

import 'package:aurora/features/chat/domain/message.dart';
import 'package:aurora/features/chat/domain/ui_message.dart';
import 'package:aurora/features/settings/domain/provider_route_config.dart';
import 'package:aurora/features/settings/presentation/settings_provider.dart';
import 'package:aurora/shared/services/capability_route_resolver.dart';
import 'package:aurora/shared/services/chat_capability_handlers.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Responses delivers each part once and pairs tool outputs by call_id',
      () async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    final provider = ProviderConfig(
        id: 'local', name: 'local', baseUrl: 'http://127.0.0.1:${server.port}');
    final route = const CapabilityRouteResolver().resolve(
        provider: provider,
        capability: ProviderCapability.chat,
        forcePreset: ProtocolPreset.openaiResponses);
    final function = {
      'type': 'function_call',
      'id': 'fc_42',
      'call_id': 'call_42',
      'name': 'lookup'
    };
    final snapshot = {
      'status': 'completed',
      'output': [
        {
          'type': 'message',
          'content': [
            {'type': 'output_text', 'text': '甲乙'},
            {'type': 'output_text', 'text': '丙'},
          ]
        },
        {...function, 'arguments': '{"x":1}'},
        {
          'type': 'function_call',
          'id': 'fc_43',
          'call_id': 'call_43',
          'name': 'other',
          'arguments': '{}'
        },
      ]
    };
    final requests = <Map>[];
    server.listen((request) async {
      final body = jsonDecode(await utf8.decoder.bind(request).join()) as Map;
      requests.add(body);
      if (body['stream'] == true) {
        request.response.headers.contentType =
            ContentType('text', 'event-stream', charset: 'utf-8');
        for (final event in [
          {
            'type': 'response.output_text.delta',
            'output_index': 0,
            'content_index': 0,
            'delta': '甲'
          },
          {
            'type': 'response.output_item.added',
            'output_index': 1,
            'item': function
          },
          {
            'type': 'response.function_call_arguments.delta',
            'output_index': 1,
            'item_id': 'fc_42',
            'delta': '{"x":'
          },
          {'type': 'response.completed', 'response': snapshot}
        ]) {
          request.response.write('data: ${jsonEncode(event)}\n\n');
        }
      } else {
        request.response.headers.contentType = ContentType.json;
        request.response.write(jsonEncode(snapshot));
      }
      await request.response.close();
    });
    final handler = OpenAiResponsesChatHandler();
    final question = Message.user('question');
    var answer = Message.ai('').asUiMessage;
    await for (final chunk in handler.streamResponse([question],
        model: 'local', provider: provider, route: route)) {
      answer = answer.appendChunk(chunk);
    }
    expect(answer.text, '甲乙丙');
    expect(
        answer.toolCalls!.map((call) => [call.id, call.name, call.arguments]), [
      ['call_42', 'lookup', '{"x":1}'],
      ['call_43', 'other', '{}']
    ]);
    final finalReply = await handler.getResponse([
      question,
      answer.toLegacy(),
      Message.tool('found', toolCallId: 'call_42'),
      Message.tool('also found', toolCallId: 'call_43')
    ], model: 'local', provider: provider, route: route);
    expect(
        finalReply.toolCalls!.map((call) => call.id), ['call_42', 'call_43']);
    final input = requests.last['input'] as List;
    expect(
        input
            .where((i) => i['type'] == 'function_call')
            .map((i) => i['call_id']),
        ['call_42', 'call_43']);
    expect(
        input
            .where((i) => i['type'] == 'function_call_output')
            .map((i) => [i['call_id'], i['output']]),
        [
          ['call_42', 'found'],
          ['call_43', 'also found']
        ]);
  });
}

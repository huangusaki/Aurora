library;

import 'dart:math';
import 'html_text_search_engine.dart';

class YandexEngine extends HtmlTextSearchEngine {
  YandexEngine({super.proxy, super.timeout, super.verify});
  @override
  String get name => 'yandex';
  @override
  String get searchUrl => 'https://yandex.com/search/site/';
  @override
  String get itemsSelector => 'li.serp-item';
  @override
  Map<String, String> get elementsSelector => const {
        'title': 'h3',
        'href': 'h3 a',
        'body': 'div.text',
      };
  @override
  Map<String, String> buildPayload({
    required String query,
    required String region,
    required String safesearch,
    String? timelimit,
    int page = 1,
    Map<String, dynamic>? extra,
  }) {
    final random = Random.secure();
    final payload = {
      'text': query,
      'web': '1',
      'searchid': '${random.nextInt(9000000) + 1000000}',
    };
    if (page > 1) {
      payload['p'] = '${page - 1}';
    }
    return payload;
  }
}

library;

import 'html_text_search_engine.dart';

class MojeekEngine extends HtmlTextSearchEngine {
  MojeekEngine({super.proxy, super.timeout, super.verify});
  @override
  String get name => 'mojeek';
  @override
  String get searchUrl => 'https://www.mojeek.com/search';
  @override
  String get itemsSelector => 'ul.results li';
  @override
  Map<String, String> get elementsSelector => const {
        'title': 'h2',
        'href': 'h2 a',
        'body': 'p.s',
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
    final payload = {
      'q': query,
    };
    if (safesearch == 'on') {
      payload['safe'] = '1';
    }
    if (page > 1) {
      payload['s'] = '${(page - 1) * 10 + 1}';
    }
    return payload;
  }
}

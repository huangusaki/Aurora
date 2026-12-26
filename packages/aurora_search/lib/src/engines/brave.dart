library;

import 'html_text_search_engine.dart';

class BraveEngine extends HtmlTextSearchEngine {
  BraveEngine({super.proxy, super.timeout, super.verify});
  @override
  String get name => 'brave';
  @override
  String get searchUrl => 'https://search.brave.com/search';
  @override
  String get itemsSelector => 'div[data-type="web"]';
  @override
  Map<String, String> get elementsSelector => const {
        'title': 'div.title, div.sitename-container',
        'href': 'a',
        'body': 'div.description',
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
      'source': 'web',
    };
    if (timelimit != null) {
      payload['tf'] = {'d': 'pd', 'w': 'pw', 'm': 'pm', 'y': 'py'}[timelimit]!;
    }
    if (page > 1) {
      payload['offset'] = '${page - 1}';
    }
    return payload;
  }
}

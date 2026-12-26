import 'dart:convert';

import 'package:aurora_search/aurora_search.dart';
import 'package:aurora_search/src/engines/bing.dart';
import 'package:aurora_search/src/engines/engines.dart' show engines;
import 'package:test/test.dart';

void main() {
  test('SearchOptions only exposes effective knobs', () {
    const options = SearchOptions(
      region: SearchRegion.canadaEnglish,
      safeSearch: SafeSearchLevel.strict,
      timeLimit: TimeLimit.week,
      maxResults: 25,
      page: 3,
      backend: 'duckduckgo,google',
    );

    final copied = options.copyWith(page: 4, backend: 'google');

    expect(copied.region, options.region);
    expect(copied.safeSearch, options.safeSearch);
    expect(copied.timeLimit, options.timeLimit);
    expect(copied.maxResults, options.maxResults);
    expect(copied.page, 4);
    expect(copied.backend, 'google');
  });

  test(
      'Bing preserves UTF-8 and URL escapes and keeps invalid redirects intact',
      () {
    final engine = BingEngine();
    addTearDown(engine.close);
    const url = 'https://example.org/测试?q=a%26b';
    final encoded = base64Url.encode(utf8.encode(url)).replaceAll('=', '');
    String parse(String payload) => engine
        .extractResults(
          '<ul id="b_results"><li class="b_algo"><h2><a href="https://bing.com/ck/a?u=a1$payload">Title</a></h2></li></ul>',
        )
        .single
        .href;
    expect(parse(encoded), url);
    expect(parse('!!!'), 'https://bing.com/ck/a?u=a1!!!');
  });

  test('HTML engines keep their own selectors and report the result provider',
      () {
    const html =
        '<div data-type="web"><a href="/brave"><div class="title">One</div></a></div>'
        '<ul class="results"><li><h2><a href="/mojeek">Two</a></h2></li></ul>'
        '<ul><li class="serp-item"><h3><a href="/yandex">Three</a></h3></li></ul>';
    for (final name in ['brave', 'mojeek', 'yandex']) {
      final engine = engines['text']![name]!();
      addTearDown(engine.close);
      final result = engine.extractResults(html).single as TextSearchResult;
      expect((result.href, result.provider, result.body), ('/$name', name, ''));
    }
  });

  test('books is no longer exposed as a supported category', () {
    expect(supportedCategories, isNot(contains('books')));
    expect(getAvailableEngines('books'), isEmpty);
    expect(isEngineAvailable('books', 'anything'), isFalse);
  });
}

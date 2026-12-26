import '../base_search_engine.dart';
import '../search_result.dart';

abstract class HtmlTextSearchEngine extends BaseSearchEngine<TextSearchResult> {
  HtmlTextSearchEngine({super.proxy, super.timeout, super.verify});

  @override
  String get category => 'text';
  @override
  String get provider => name;
  @override
  String get searchMethod => 'GET';

  @override
  List<TextSearchResult> extractResults(String htmlText) {
    final selectors = elementsSelector;
    final results = <TextSearchResult>[];
    for (final item in extractTree(htmlText).querySelectorAll(itemsSelector)) {
      final title = item.querySelector(selectors['title']!)?.text ?? '';
      final href =
          item.querySelector(selectors['href']!)?.attributes['href'] ?? '';
      if (title.isEmpty && href.isEmpty) continue;
      results.add(TextSearchResult.normalized(
        title: title,
        href: href,
        body: item.querySelector(selectors['body']!)?.text ?? '',
        provider: name,
      ));
    }
    return results;
  }
}

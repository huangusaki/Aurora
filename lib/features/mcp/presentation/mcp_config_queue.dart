/// Serializes loads and edits for one MCP configuration file.
class McpConfigQueue {
  McpConfigQueue(this.read);
  final Future<void> Function() read;
  Future<void> _tail = Future.value();
  bool _loaded = false;

  Future<void> run({bool refresh = false, Future<void> Function()? edit}) {
    final result = _tail.then((_) async {
      if (!_loaded || refresh) {
        _loaded = false;
        await read();
        _loaded = true;
      }
      await edit?.call();
    });
    // Errors are returned to this caller. The next edit can still run.
    _tail = result.then<void>((_) {}, onError: (Object _) {});
    return result;
  }
}

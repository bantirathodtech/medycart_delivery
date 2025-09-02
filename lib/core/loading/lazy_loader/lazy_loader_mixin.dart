// lib/core/mixins/lazy_loader_mixin.dart
import 'package:flutter/foundation.dart';

mixin LazyLoaderMixin on ChangeNotifier {
  bool _isLoadingMore = false;
  bool get isLoadingMore => _isLoadingMore;

  void setLoadingMore(bool loading) {
    _isLoadingMore = loading;
    notifyListeners();
  }

  Future<void> loadMoreData(Future<void> Function() loadMoreFunction) async {
    if (_isLoadingMore) return;
    setLoadingMore(true);
    try {
      await loadMoreFunction();
    } finally {
      setLoadingMore(false);
    }
  }
}

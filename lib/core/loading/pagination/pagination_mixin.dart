// lib/core/mixins/pagination_mixin.dart
import 'package:flutter/foundation.dart';

import '../../data/cache/cache_manager.dart';

mixin PaginationMixin<T> on ChangeNotifier {
  final List<T> _items = [];
  int _page = 1;
  bool _hasMore = true;
  bool _isLoading = false;
  String? _cacheKey;

  List<T> get items => _items;
  bool get hasMore => _hasMore;
  bool get isLoading => _isLoading;

  void setCacheKey(String key) => _cacheKey = key;

  Future<void> loadFromCache() async {
    if (_cacheKey == null) return;
    final cached = await CacheManager().get<List>(_cacheKey!);
    if (cached != null) {
      _items.clear();
      _items.addAll(cached.cast<T>());
      notifyListeners();
    }
  }

  Future<void> loadMore(Future<List<T>> Function(int page) fetchPage) async {
    if (!_hasMore || _isLoading) return;

    _isLoading = true;
    notifyListeners();

    try {
      final newItems = await fetchPage(_page);
      if (newItems.isEmpty) {
        _hasMore = false;
      } else {
        _items.addAll(newItems);
        _page++;
        // Cache updated items
        if (_cacheKey != null) {
          await CacheManager().put(_cacheKey!, _items);
        }
      }
    } catch (e) {
      debugPrint("PaginationMixin loadMore error: $e");
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void resetPagination() {
    _items.clear();
    _page = 1;
    _hasMore = true;
    notifyListeners();
    if (_cacheKey != null) {
      CacheManager().remove(_cacheKey!);
    }
  }
}

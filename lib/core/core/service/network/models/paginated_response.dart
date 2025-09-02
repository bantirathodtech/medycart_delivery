// lib/core/network/models/paginated_response.dart

/// Generic paginated response wrapper
/// Features:
/// - Type-safe pagination
/// - Lazy loading support
/// - Page merging
class PaginatedResponse<T> {
  final List<T> items;
  final int currentPage;
  final int totalPages;
  final int totalItems;
  final bool hasMore;

  PaginatedResponse({
    required this.items,
    required this.currentPage,
    required this.totalPages,
    required this.totalItems,
    this.hasMore = false,
  });

  factory PaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic) mapper,
  ) {
    return PaginatedResponse(
      items: (json['items'] as List).map(mapper).toList(),
      currentPage: json['current_page'] ?? 1,
      totalPages: json['total_pages'] ?? 1,
      totalItems: json['total_items'] ?? json['items']?.length ?? 0,
      hasMore: (json['current_page'] ?? 1) < (json['total_pages'] ?? 1),
    );
  }

  PaginatedResponse<T> merge(PaginatedResponse<T> newPage) {
    return PaginatedResponse(
      items: [...items, ...newPage.items],
      currentPage: newPage.currentPage,
      totalPages: newPage.totalPages,
      totalItems: newPage.totalItems,
      hasMore: newPage.hasMore,
    );
  }
}

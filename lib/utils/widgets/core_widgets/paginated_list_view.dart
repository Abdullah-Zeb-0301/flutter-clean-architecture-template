import 'dart:async';

import 'package:muebly/exports.dart';

class PaginatedListView<T> extends StatefulWidget {
  const PaginatedListView({
    required this.items,
    required this.itemBuilder,
    required this.onRefresh,
    required this.onLoadMore,
    required this.isLoading,
    required this.isLoadingMore,
    required this.hasMoreData,
    super.key,
    this.emptyTitle,
    this.emptySubtitle,
    this.emptyIcon,
    this.errorMessage,
    this.onRetry,
    this.separatorBuilder,
    this.padding,
    this.physics,
    this.shrinkWrap = false,
    this.loadMoreThreshold = 200,
  });

  final List<T> items;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final Future<void> Function() onRefresh;
  final Future<void> Function() onLoadMore;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasMoreData;
  final String? emptyTitle;
  final String? emptySubtitle;
  final String? emptyIcon;
  final String? errorMessage;
  final VoidCallback? onRetry;
  final Widget Function(BuildContext context, int index)? separatorBuilder;
  final EdgeInsetsGeometry? padding;
  final ScrollPhysics? physics;
  final bool shrinkWrap;
  final double loadMoreThreshold;

  @override
  State<PaginatedListView<T>> createState() => _PaginatedListViewState<T>();
}

class _PaginatedListViewState<T> extends State<PaginatedListView<T>> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent -
                widget.loadMoreThreshold &&
        !widget.isLoadingMore &&
        widget.hasMoreData &&
        widget.items.isNotEmpty) {
      widget.onLoadMore();
    }
  }

  Widget _buildEmptyState() {
    return EmptyStateWidget(
      image: widget.emptyIcon,
      text: widget.emptyTitle ?? 'No items found',
      subtitle: widget.emptySubtitle ?? '',
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: RetryWidget(
        message: widget.errorMessage ?? 'Something went wrong',
        onRetry: widget.onRetry ?? widget.onRefresh,
      ),
    );
  }

  Widget _buildLoadingState() {
    return const LoadingWidget();
  }

  Widget _buildListView() {
    final itemCount = widget.items.length + (widget.isLoadingMore ? 1 : 0);

    return RefreshIndicator.adaptive(
      onRefresh: widget.onRefresh,
      child: ListView.separated(
        controller: _scrollController,
        padding: widget.padding,
        physics: widget.physics,
        shrinkWrap: widget.shrinkWrap,
        itemCount: itemCount,
        separatorBuilder:
            widget.separatorBuilder ??
            (context, index) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          // Show loading indicator at the end
          if (index >= widget.items.length) {
            return const Center(
              child: Padding(
                padding: EdgeInsetsDirectional.all(16),
                child: LoadingWidget(),
              ),
            );
          }

          final item = widget.items[index];
          return widget.itemBuilder(context, item, index);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Show error state if there's an error and no items
    if (widget.errorMessage != null && widget.items.isEmpty) {
      return _buildErrorState();
    }

    // Show loading state on initial load
    if (widget.isLoading && widget.items.isEmpty) {
      return _buildLoadingState();
    }

    // Show empty state if no items and not loading
    if (widget.items.isEmpty && !widget.isLoading) {
      return _buildEmptyState();
    }

    // Show list view with items
    return _buildListView();
  }
}

// Specialized widget for sliver lists
class PaginatedSliverListView<T> extends StatefulWidget {
  const PaginatedSliverListView({
    required this.items,
    required this.itemBuilder,
    required this.onRefresh,
    required this.onLoadMore,
    required this.isLoading,
    required this.isLoadingMore,
    required this.hasMoreData,
    super.key,
    this.loadMoreThreshold = 200,
  });

  final List<T> items;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final Future<void> Function() onRefresh;
  final Future<void> Function() onLoadMore;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasMoreData;
  final double loadMoreThreshold;

  @override
  State<PaginatedSliverListView<T>> createState() =>
      _PaginatedSliverListViewState<T>();
}

class _PaginatedSliverListViewState<T>
    extends State<PaginatedSliverListView<T>> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent -
                widget.loadMoreThreshold &&
        !widget.isLoadingMore &&
        widget.hasMoreData &&
        widget.items.isNotEmpty) {
      widget.onLoadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final itemCount = widget.items.length + (widget.isLoadingMore ? 1 : 0);

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          // Show loading indicator at the end
          if (index >= widget.items.length) {
            return const Center(
              child: Padding(
                padding: EdgeInsetsDirectional.all(16),
                child: LoadingWidget(),
              ),
            );
          }

          final item = widget.items[index];
          return widget.itemBuilder(context, item, index);
        },
        childCount: itemCount,
      ),
    );
  }
}

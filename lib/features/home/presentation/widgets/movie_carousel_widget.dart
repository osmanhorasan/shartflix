import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shartflix/features/home/presentation/providers/providers.dart';
import 'package:shartflix/features/home/presentation/widgets/movie_card_widget.dart';

class MovieCarouselWidget extends ConsumerStatefulWidget {
  const MovieCarouselWidget({super.key, required this.movies});
  final List<Map<String, dynamic>> movies;

  @override
  ConsumerState<MovieCarouselWidget> createState() => _MovieCarouselWidgetState();
}

final PageController pageViewController = PageController();

class _MovieCarouselWidgetState extends ConsumerState<MovieCarouselWidget> {
  int _lastRequestedPage = 1;

  @override
  void initState() {
    super.initState();
    pageViewController.addListener(_onScroll);
  }

  @override
  void dispose() {
    pageViewController.removeListener(_onScroll);
    super.dispose();
  }

  void _onScroll() {
    final movieState = ref.read(movieViewModelProvider);
    if (movieState.isLoadingMore || !movieState.hasMore) return;

    // Yaklaşık son 2 karta gelince yeni sayfayı iste
    final currentPageViewPage = pageViewController.page ?? 0.0;
    final itemCount = widget.movies.length;
    if (itemCount == 0) return;

    final thresholdIndex = itemCount - 2;
    if (currentPageViewPage >= thresholdIndex) {
      final nextPage = movieState.currentPage + 1;
      if (nextPage != _lastRequestedPage) {
        _lastRequestedPage = nextPage;
        ref.read(movieViewModelProvider.notifier).fetchMovies(page: nextPage);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final movieState = ref.watch(movieViewModelProvider);
    return Stack(
      children: [
        PageView(
          controller: pageViewController,
          scrollDirection: Axis.vertical,
          children: widget.movies.map((e) => MovieCardWidget(movie: e)).toList(),
        ),
        if (movieState.isLoadingMore)
          const Positioned(
            bottom: 16,
            left: 0,
            right: 0,
            child: Center(child: CircularProgressIndicator()),
          ),
      ],
    );
  }
}

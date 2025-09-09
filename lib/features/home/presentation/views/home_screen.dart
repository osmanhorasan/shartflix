import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shartflix/features/home/presentation/widgets/movie_carousel_widget.dart';
import 'package:shartflix/shared/widgets/layout_screen.dart';
import 'package:shartflix/features/home/presentation/providers/providers.dart';
import 'package:shartflix/shared/widgets/responsive_text_widget.dart';
import 'package:shartflix/core/localization/localization_helper.dart';
import 'package:shartflix/shared/widgets/language_switcher_widget.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(movieViewModelProvider.notifier).fetchMovies(page: 1));
    
  }

  @override
  Widget build(BuildContext context) {
    final movieState = ref.watch(movieViewModelProvider);
    final List<Map<String, dynamic>> movies = movieState.movies.map((m) => m.toJson()).toList();
   

    return LayoutScreen(
      title: LocalizationHelper.getHome(context),
      currentIndex: 0,
      showBottomNavigationBar: true,
      showAppBar: false,
      isPadding: false,
      actions: [
        const LanguageToggleButton(),
      ],
      child: (authState, authViewModel) {
        if (movieState.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (movieState.error != null) {
          return Center(child: LocalizedResponsiveText((context) => movieState.error!));
        }
        if (movies.isEmpty) {
          return Center(child: LocalizedResponsiveText(LocalizationHelper.getNoMoviesFound));
        }
        return MovieCarouselWidget(movies: movies);
      },
    );
  }
}

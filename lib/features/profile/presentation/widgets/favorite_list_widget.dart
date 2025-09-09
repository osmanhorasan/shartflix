import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shartflix/core/constants/constants.dart';
import 'package:shartflix/features/home/data/model/movie_model.dart';
import 'package:shartflix/features/home/presentation/providers/providers.dart';
import 'package:shartflix/features/profile/presentation/widgets/favorite_movie_card_widget.dart';
import 'package:shartflix/shared/widgets/responsive_text_widget.dart';
import 'package:shartflix/core/localization/localization_helper.dart';

class FavoriteListWidget extends ConsumerStatefulWidget {
  const FavoriteListWidget({super.key});

  @override
  ConsumerState<FavoriteListWidget> createState() => _FavoriteListWidgetState();
}

class _FavoriteListWidgetState extends ConsumerState<FavoriteListWidget> {
  bool _isLoading = false;
  String? _error;
  List<MovieModel> _favorites = <MovieModel>[];

  @override
  void initState() {
    super.initState();
    _fetchFavorites();
  }

  Future<void> _fetchFavorites() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final usecase = ref.read(favoriteMoviesUseCaseProvider);
      final result = await usecase.call();
      setState(() {
        _favorites = result;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            LocalizedResponsiveText((context) => _error!),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _fetchFavorites,
              child: LocalizedResponsiveText(LocalizationHelper.getTryAgain),
            )
          ],
        ),
      );
    }
    if (_favorites.isEmpty) {
      return Center(child: LocalizedResponsiveText(LocalizationHelper.getNoFavoriteMovies));
    }

    final List<Map<String, dynamic>> data =
        _favorites.map((e) => e.toJson()).toList();

    return GridView.builder(
     
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 220,
        crossAxisSpacing: DimensionConstants.paddingM,
        mainAxisSpacing: DimensionConstants.paddingM,
        childAspectRatio: DimensionConstants.posterAspectRatio,
      ),
      itemCount: data.length,
      itemBuilder: (context, index) {
        final movie = data[index];
        return FavoriteMovieCardWidget(movie: movie);
      },
    );
  }
}
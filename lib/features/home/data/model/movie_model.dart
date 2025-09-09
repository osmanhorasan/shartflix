class MovieModel {
  final String _id;
  final String id;
  final String title;
  final String year;
  final String rated;
  final String released;
  final String runtime;
  final String genre;
  final String director;
  final String writer;
  final String actors;
  final String plot;
  final String language;
  final String country;
  final String awards;
  final String poster;
  final String metascore;
  final String imdbRating;
  final String imdbVotes;
  final String imdbID;
  final String type;
  final String response;
  final List<String> images;
  final bool comingSoon;
  final bool isFavorite;

  MovieModel({
    required String mongoId,
    required this.id,
    required this.title,
    required this.year,
    required this.rated,
    required this.released,
    required this.runtime,
    required this.genre,
    required this.director,
    required this.writer,
    required this.actors,
    required this.plot,
    required this.language,
    required this.country,
    required this.awards,
    required this.poster,
    required this.metascore,
    required this.imdbRating,
    required this.imdbVotes,
    required this.imdbID,
    required this.type,
    required this.response,
    required this.images,
    required this.comingSoon,
    required this.isFavorite,
  }) : _id = mongoId;

  String get mongoId => _id;

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    final List<dynamic> imagesJson = (json['Images'] as List?) ?? <dynamic>[];
    return MovieModel(
      mongoId: (json['_id'] as String?) ?? (json['id'] as String?) ?? '',
      id: (json['id'] as String?) ?? (json['_id'] as String?) ?? '',
      title: (json['Title'] as String?) ?? '',
      year: (json['Year'] as String?) ?? '',
      rated: (json['Rated'] as String?) ?? '',
      released: (json['Released'] as String?) ?? '',
      runtime: (json['Runtime'] as String?) ?? '',
      genre: (json['Genre'] as String?) ?? '',
      director: (json['Director'] as String?) ?? '',
      writer: (json['Writer'] as String?) ?? '',
      actors: (json['Actors'] as String?) ?? '',
      plot: (json['Plot'] as String?) ?? '',
      language: (json['Language'] as String?) ?? '',
      country: (json['Country'] as String?) ?? '',
      awards: (json['Awards'] as String?) ?? '',
      poster: _fixPosterUrl((json['Poster'] ?? '').toString()),
      metascore: (json['Metascore'] as String?) ?? '',
      imdbRating: (json['imdbRating'] as String?) ?? '',
      imdbVotes: (json['imdbVotes'] as String?) ?? '',
      imdbID: (json['imdbID'] as String?) ?? '',
      type: (json['Type'] as String?) ?? '',
      response: (json['Response'] as String?) ?? '',
      images: imagesJson.map((e) => e.toString()).toList(),
      comingSoon: (json['ComingSoon'] as bool?) ?? false,
      isFavorite: (json['isFavorite'] as bool?) ?? false,
    );
  }

  static String _fixPosterUrl(String url) {
    if (url.isEmpty) return url;

    // HTTP'yi HTTPS'e çevir
    if (url.startsWith('http://')) {
      url = url.replaceFirst('http://', 'https://');
    }

    // URL'deki boşlukları encode et
    url = Uri.encodeFull(url);

    return url;
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': _id,
      'id': id,
      'Title': title,
      'Year': year,
      'Rated': rated,
      'Released': released,
      'Runtime': runtime,
      'Genre': genre,
      'Director': director,
      'Writer': writer,
      'Actors': actors,
      'Plot': plot,
      'Language': language,
      'Country': country,
      'Awards': awards,
      'Poster': poster,
      'Metascore': metascore,
      'imdbRating': imdbRating,
      'imdbVotes': imdbVotes,
      'imdbID': imdbID,
      'Type': type,
      'Response': response,
      'Images': images,
      'ComingSoon': comingSoon,
      'isFavorite': isFavorite,
    };
  }
}

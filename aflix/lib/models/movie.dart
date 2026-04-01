class Movie {
  final String id;
  final String title;
  final String thumbnailUrl;
  final String videoUrl;
  final String description;
  final String genre;
  final double rating;
  final String year;
  final List<String> cast;

  Movie({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
    required this.videoUrl,
    required this.description,
    required this.genre,
    required this.rating,
    required this.year,
    required this.cast,
  });
}

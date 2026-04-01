import 'package:flutter/foundation.dart';
import '../models/profile.dart';
import '../models/movie.dart';

class AppState extends ChangeNotifier {
  UserProfile? _activeProfile;
  final List<Movie> _watchlist = [];
  final List<Movie> _downloads = [];

  UserProfile? get activeProfile => _activeProfile;
  List<Movie> get watchlist => _watchlist;
  List<Movie> get downloads => _downloads;

  void setActiveProfile(UserProfile profile) {
    _activeProfile = profile;
    notifyListeners();
  }

  void toggleWatchlist(Movie movie) {
    final index = _watchlist.indexWhere((m) => m.id == movie.id);
    if (index >= 0) {
      _watchlist.removeAt(index);
    } else {
      _watchlist.add(movie);
    }
    notifyListeners();
  }

  bool isInWatchlist(String movieId) {
    return _watchlist.any((m) => m.id == movieId);
  }

  void toggleDownload(Movie movie) {
    final index = _downloads.indexWhere((m) => m.id == movie.id);
    if (index >= 0) {
      _downloads.removeAt(index);
    } else {
      _downloads.add(movie);
    }
    notifyListeners();
  }

  bool isDownloaded(String movieId) {
    return _downloads.any((m) => m.id == movieId);
  }
}

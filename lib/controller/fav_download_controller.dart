
import 'package:flutter/material.dart';
import '../model/movie_model.dart';

class FavDownloadController extends ChangeNotifier {
  final List<MovieModel> _favs = [];
  final List<MovieModel> _downloads = [];

  List<MovieModel> get favs => _favs;
  List<MovieModel> get downloads => _downloads;

  void addToFav(MovieModel movie) {
    if (!_favs.any((m) => m.id == movie.id)) {
      _favs.add(movie);
      notifyListeners();
    }
  }

  void addToDownload(MovieModel movie) {
    if (!_downloads.any((m) => m.id == movie.id)) {
      _downloads.add(movie);
      notifyListeners();
    }
  }

  void removeFromFav(int id) {
    _favs.removeWhere((m) => m.id == id);
    notifyListeners();
  }

  void removeFromDownload(int id) {
    _downloads.removeWhere((m) => m.id == id);
    notifyListeners();
  }
}

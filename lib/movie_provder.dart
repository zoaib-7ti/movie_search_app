import 'package:flutter/material.dart';
import '../services/tmdb_service.dart';
import '../models/movie.dart';

class MovieProvider extends ChangeNotifier {
  List<Movie> _movies = [];
  bool _isLoading = false;
  String? _errorMessage;
  
  final TMDBService _tmdbService = TMDBService();
  TMDBService get tmdbService => _tmdbService;
  List<Movie> get movies => _movies;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // 🔴 FIX: Make sure this returns Future<void> NOT Future<String>
  Future<void> searchMovies(String query) async {  // ← This is correct
    if (query.isEmpty) {
      _errorMessage = 'Please enter a movie name';
      notifyListeners();
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    _movies = [];
    notifyListeners();

    try {
      // This returns List<Map<String, dynamic>> from your service
      final results = await _tmdbService.searchMovies(query);
      
      // Convert to Movie objects
      _movies = results.map((json) => Movie.fromJson(json)).toList();
      
      if (_movies.isEmpty) {
        _errorMessage = 'No movies found';
      }
      
      _isLoading = false;
      notifyListeners();
      
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Failed to search movies: $e';
      notifyListeners();
    }
  }

  void clearResults() {
    _movies = [];
    _errorMessage = null;
    notifyListeners();
  }
}
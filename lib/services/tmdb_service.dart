import 'dart:convert';
import 'package:http/http.dart' as http;

class TMDBService {
  // 🔴 IMPORTANT: Replace with your actual API key
  final String apiKey = '43cff318b751b115bb53c341bd9bdef2';
  final String baseUrl = 'https://api.themoviedb.org/3';
  final String imageBaseUrl = 'https://image.tmdb.org/t/p/w500';

  Future<List<Map<String, dynamic>>> searchMovies(String query) async {
    try {
      final url = Uri.parse(
        '$baseUrl/search/movie?api_key=$apiKey&query=${Uri.encodeComponent(query)}',
      );

      print('Searching: $url');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return List<Map<String, dynamic>>.from(data['results'] ?? []);
      } else {
        print('Error ${response.statusCode}: ${response.body}');
        return [];
      }
    } catch (e) {
      print('Exception: $e');
      return [];
    }
  }

  Future<Map<String, dynamic>?> getMovieDetails(int movieId) async {
    try {
      final url = Uri.parse(
        '$baseUrl/movie/$movieId?api_key=$apiKey&append_to_response=credits',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
      return null;
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }

  String getImageUrl(String? path) {
    if (path == null || path.isEmpty) return '';
    return '$imageBaseUrl$path';
  }
}

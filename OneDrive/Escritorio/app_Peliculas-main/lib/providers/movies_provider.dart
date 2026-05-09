import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:peliculas_app/models/models.dart';

class MoviesProvider extends ChangeNotifier {
  final String _apiKey = '6f3955ea5c304d7d2b7e4b515e3fab74';
  final String _baseUrl = 'api.themoviedb.org';
  final String _language = 'es-ES';

  List<Movie> onDisplayMovies = [];

  MoviesProvider() {
    debugPrint('MoviesProvider inicializado');
    getOnDisplayMovies();
  }

  Future<void> getOnDisplayMovies() async {
    try {
      final url = Uri.https(_baseUrl, '/3/movie/now_playing', {
        'api_key': _apiKey,
        'language': _language,
        'page': '1',
      });
      final response = await http.get(url);
      if (response.statusCode != 200) {
        debugPrint('TMDB error: ${response.statusCode}');
        return;
      }

      final nowPlayingResponse = NowPlayingResponse.fromJson(response.body);
      onDisplayMovies = nowPlayingResponse.results;
      notifyListeners();
    } catch (error) {
      debugPrint('Error cargando películas: $error');
    }
  }
}

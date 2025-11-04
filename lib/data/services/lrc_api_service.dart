import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/song_lyrics.dart';
import 'endpoints.dart';

class LrcApiService {
  Future<SongLyrics?> getLyrics({
    required String trackName,
    required String artistName,
    required String albumName,
    required int duration,
  }) async {
    final url = Uri.parse(
      LrcEndpoints.getLyrics(
        trackName: trackName,
        artistName: artistName,
        albumName: albumName,
        duration: duration,
      ),
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return SongLyrics.fromJson(data);
      } else if (response.statusCode == 404) {
        return null;
      } else {
        throw Exception('Error en API: ${response.statusCode}');
      }
    } catch (e) {
      print('Error llamando LRCLIB API: $e');
      return null;
    }
  }

  Future<List<SongLyrics>> search({
    String? q,
    String? trackName,
    String? artistName,
    String? albumName,
  }) async {
    final url = Uri.parse(
      LrcEndpoints.search(
        q: q,
        trackName: trackName,
        artistName: artistName,
        albumName: albumName,
      ),
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as List;
        return data.map((e) => SongLyrics.fromJson(e)).toList();
      } else {
        throw Exception('Error en API: ${response.statusCode}');
      }
    } catch (e) {
      print('Error llamando LRCLIB API: $e');
      return [];
    }
  }
}

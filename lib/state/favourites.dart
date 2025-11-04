import 'package:synq/data/models/song_lyrics.dart';

class Favorites {
  static final List<SongLyrics> songs = [];

  static bool isFavorite(SongLyrics song) {
    return songs.any(
      (s) => s.trackName == song.trackName && s.artistName == song.artistName,
    );
  }

  static void toggleFavorite(SongLyrics song) {
    if (isFavorite(song)) {
      songs.removeWhere(
        (s) => s.trackName == song.trackName && s.artistName == song.artistName,
      );
    } else {
      songs.add(song);
    }
  }
}

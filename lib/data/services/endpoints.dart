class LrcEndpoints {
  static const baseUrl = 'https://lrclib.net/api';

  static String getLyrics({
    required String trackName,
    required String artistName,
    required String albumName,
    required int duration,
  }) {
    return '$baseUrl/get?'
        '&artist_name=${Uri.encodeComponent(artistName)}'
        'track_name=${Uri.encodeComponent(trackName)}'
        '&album_name=${Uri.encodeComponent(albumName)}'
        '&duration=$duration';
  }

  static String search({
    String? q,
    String? trackName,
    String? artistName,
    String? albumName,
  }) {
    final params = <String, String>{};
    if (q != null) params['q'] = q;
    if (trackName != null) params['track_name'] = trackName;
    if (artistName != null) params['artist_name'] = artistName;
    if (albumName != null) params['album_name'] = albumName;

    final queryString = params.entries
        .map(
          (e) =>
              '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}',
        )
        .join('&');

    return '$baseUrl/search?$queryString';
  }
}

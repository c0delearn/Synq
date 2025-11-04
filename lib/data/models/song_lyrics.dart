class SongLyrics {
  final int id;
  final String trackName;
  final String artistName;
  final String albumName;
  final double duration;
  final bool instrumental;
  final String plainLyrics;
  final String syncedLyrics;

  SongLyrics({
    required this.id,
    required this.trackName,
    required this.artistName,
    required this.albumName,
    required this.duration,
    required this.instrumental,
    required this.plainLyrics,
    required this.syncedLyrics,
  });

  factory SongLyrics.fromJson(Map<String, dynamic> json) {
    return SongLyrics(
      id: json['id'],
      trackName: json['trackName'],
      artistName: json['artistName'],
      albumName: json['albumName'],
      duration: json['duration'],
      instrumental: json['instrumental'],
      plainLyrics: json['plainLyrics'] ?? '',
      syncedLyrics: json['syncedLyrics'] ?? '',
    );
  }
}
